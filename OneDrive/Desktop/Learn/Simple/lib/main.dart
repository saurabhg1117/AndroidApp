import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gold Jewellery Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.amber,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  double gstPercentage = 3.0;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      gstPercentage = prefs.getDouble('gst_percentage') ?? 3.0;
    });
  }

  void _updateGstPercentage(double newGst) {
    setState(() {
      gstPercentage = newGst;
    });
    SharedPreferences.getInstance().then((prefs) {
      prefs.setDouble('gst_percentage', newGst);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          GoldCalculatorPage(
            gstPercentage: gstPercentage,
            onGstChanged: _updateGstPercentage,
          ),
          HistoryPage(gstPercentage: gstPercentage),
          SettingsPage(
            gstPercentage: gstPercentage,
            onGstChanged: _updateGstPercentage,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class GoldCalculatorPage extends StatefulWidget {
  final double gstPercentage;
  final Function(double) onGstChanged;

  const GoldCalculatorPage({
    super.key,
    required this.gstPercentage,
    required this.onGstChanged,
  });

  @override
  State<GoldCalculatorPage> createState() => _GoldCalculatorPageState();
}

class _GoldCalculatorPageState extends State<GoldCalculatorPage> {
  // Carat options: 18K, 20K, 22K
  final List<int> caratOptions = [18, 20, 22];
  int selectedCarat = 22;
  
  // Purity percentages
  final Map<int, double> purityMap = {
    18: 0.75,    // 75%
    20: 0.8333,  // 83.33%
    22: 0.9167,  // 91.67%
  };

  // Input controllers
  final TextEditingController gramsController = TextEditingController();
  final TextEditingController makingChargeController = TextEditingController();
  final TextEditingController goldRateController = TextEditingController();

  // State variables
  double currentGoldRate = 0.0;
  bool isLoading = false;
  String? errorMessage;
  CalculationResult? calculationResult;

  final NumberFormat currencyFormat = NumberFormat.currency(
    symbol: '₹',
    decimalDigits: 2,
  );

  @override
  void initState() {
    super.initState();
    fetchGoldRate();
  }

  @override
  void dispose() {
    gramsController.dispose();
    makingChargeController.dispose();
    goldRateController.dispose();
    super.dispose();
  }

  // Fetch gold rate from API
  Future<void> fetchGoldRate() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    // Try multiple API endpoints for better reliability
    final List<Map<String, dynamic>> apiEndpoints = [
      {
        'url': 'https://api.metals.live/v1/spot/gold',
        'parser': (data) {
          if (data is Map && data.containsKey('price')) {
            return (data['price'] as num).toDouble();
          }
          return null;
        },
      },
    ];

    double? fetchedRate;

    // Try each API endpoint
    for (var endpoint in apiEndpoints) {
      try {
        final response = await http.get(
          Uri.parse(endpoint['url'] as String),
          headers: {'Accept': 'application/json'},
        ).timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final parser = endpoint['parser'] as double? Function(dynamic);
          fetchedRate = parser(data);
          
          if (fetchedRate != null && fetchedRate > 0) {
            setState(() {
              currentGoldRate = fetchedRate!;
              goldRateController.text = fetchedRate!.toStringAsFixed(2);
              isLoading = false;
              errorMessage = null;
            });
            return;
          }
        }
      } catch (e) {
        continue;
      }
    }

    // If all APIs fail, use default rate
    setState(() {
      currentGoldRate = 6500.0;
      goldRateController.text = currentGoldRate.toStringAsFixed(2);
      isLoading = false;
      errorMessage = 'Could not fetch live rate. Using default ₹6,500/gram. Please update manually.';
    });
  }

  void calculatePrice() {
    final grams = double.tryParse(gramsController.text) ?? 0.0;
    final makingCharge = double.tryParse(makingChargeController.text) ?? 0.0;
    final goldRate = double.tryParse(goldRateController.text) ?? currentGoldRate;

    if (grams <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid weight in grams')),
      );
      return;
    }

    if (goldRate <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter valid gold rate')),
      );
      return;
    }

    final purity = purityMap[selectedCarat] ?? 0.9167;
    
    // Calculate gold value
    final goldValue = goldRate * grams * purity;
    
    // Making charges
    final makingCharges = makingCharge;
    
    // Subtotal before GST
    final subtotal = goldValue + makingCharges;
    
    // GST (customizable percentage)
    final gst = subtotal * (widget.gstPercentage / 100);
    
    // Total price
    final totalPrice = subtotal + gst;

    final result = CalculationResult(
      goldValue: goldValue,
      makingCharges: makingCharges,
      gst: gst,
      totalPrice: totalPrice,
      goldRate: goldRate,
      grams: grams,
      carat: selectedCarat,
      purity: purity,
      timestamp: DateTime.now(),
    );

    setState(() {
      calculationResult = result;
    });

    // Save to history
    _saveToHistory(result);
  }

  Future<void> _saveToHistory(CalculationResult result) async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getStringList('calculation_history') ?? [];
    
    final historyItem = {
      'goldRate': result.goldRate,
      'grams': result.grams,
      'carat': result.carat,
      'makingCharges': result.makingCharges,
      'goldValue': result.goldValue,
      'gst': result.gst,
      'totalPrice': result.totalPrice,
      'timestamp': result.timestamp.toIso8601String(),
    };
    
    historyJson.insert(0, jsonEncode(historyItem));
    
    // Keep only last 50 calculations
    if (historyJson.length > 50) {
      historyJson.removeRange(50, historyJson.length);
    }
    
    await prefs.setStringList('calculation_history', historyJson);
  }

  Future<void> _shareCalculation() async {
    if (calculationResult == null) return;

    final result = calculationResult!;
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');
    
    final shareText = '''
💰 Gold Jewellery Price Calculation

📊 Details:
• Gold Rate: ${currencyFormat.format(result.goldRate)}/gram
• Carat: ${result.carat}K (${(result.purity * 100).toStringAsFixed(2)}% pure)
• Weight: ${result.grams} grams
• Making Charges: ${currencyFormat.format(result.makingCharges)}

💵 Breakdown:
• Gold Value: ${currencyFormat.format(result.goldValue)}
• Making Charges: ${currencyFormat.format(result.makingCharges)}
• GST (${widget.gstPercentage}%): ${currencyFormat.format(result.gst)}

🎯 Total Price: ${currencyFormat.format(result.totalPrice)}

Calculated on: ${dateFormat.format(result.timestamp)}
''';

    await Share.share(shareText, subject: 'Gold Jewellery Price Calculation');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gold Jewellery Calculator'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 2,
        actions: calculationResult != null
            ? [
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: _shareCalculation,
                  tooltip: 'Share Calculation',
                ),
              ]
            : null,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Gold Rate Section
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Current Gold Rate',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.refresh),
                          onPressed: isLoading ? null : fetchGoldRate,
                          tooltip: 'Refresh Gold Rate',
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: goldRateController,
                      decoration: const InputDecoration(
                        labelText: 'Gold Rate (₹ per gram)',
                        prefixIcon: Icon(Icons.currency_rupee),
                        border: OutlineInputBorder(),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                    ),
                    if (errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(
                          errorMessage!,
                          style: TextStyle(
                            color: Colors.orange.shade700,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Carat Selection
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Gold Purity (Carat)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SegmentedButton<int>(
                      segments: caratOptions.map((carat) {
                        return ButtonSegment<int>(
                          value: carat,
                          label: Text('${carat}K'),
                          tooltip: '${carat}K (${(purityMap[carat]! * 100).toStringAsFixed(1)}% pure)',
                        );
                      }).toList(),
                      selected: {selectedCarat},
                      onSelectionChanged: (Set<int> newSelection) {
                        setState(() {
                          selectedCarat = newSelection.first;
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Purity: ${(purityMap[selectedCarat]! * 100).toStringAsFixed(2)}%',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Weight Input
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Weight',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: gramsController,
                      decoration: const InputDecoration(
                        labelText: 'Weight in Grams',
                        prefixIcon: Icon(Icons.scale),
                        border: OutlineInputBorder(),
                        hintText: 'Enter weight (e.g., 10.5)',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Making Charge Input
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Making Charges',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: makingChargeController,
                      decoration: const InputDecoration(
                        labelText: 'Making Charges (₹)',
                        prefixIcon: Icon(Icons.build),
                        border: OutlineInputBorder(),
                        hintText: 'Enter making charges',
                      ),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Calculate Button
            ElevatedButton.icon(
              onPressed: calculatePrice,
              icon: const Icon(Icons.calculate),
              label: const Text(
                'Calculate Price',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.amber.shade700,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            // Results Section
            if (calculationResult != null) ...[
              Card(
                elevation: 4,
                color: Colors.amber.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Price Breakdown',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.share),
                            onPressed: _shareCalculation,
                            tooltip: 'Share',
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      _buildResultRow(
                        'Gold Rate (${calculationResult!.carat}K)',
                        currencyFormat.format(calculationResult!.goldRate),
                      ),
                      _buildResultRow(
                        'Weight',
                        '${calculationResult!.grams} grams',
                      ),
                      _buildResultRow(
                        'Purity',
                        '${(calculationResult!.purity * 100).toStringAsFixed(2)}%',
                      ),
                      _buildResultRow(
                        'Gold Value',
                        currencyFormat.format(calculationResult!.goldValue),
                      ),
                      _buildResultRow(
                        'Making Charges',
                        currencyFormat.format(calculationResult!.makingCharges),
                      ),
                      const Divider(height: 24),
                      _buildResultRow(
                        'Subtotal',
                        currencyFormat.format(
                          calculationResult!.goldValue + calculationResult!.makingCharges,
                        ),
                      ),
                      _buildResultRow(
                        'GST (${widget.gstPercentage}%)',
                        currencyFormat.format(calculationResult!.gst),
                      ),
                      const Divider(height: 24),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Price',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              currencyFormat.format(calculationResult!.totalPrice),
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepOrange,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class HistoryPage extends StatefulWidget {
  final double gstPercentage;

  const HistoryPage({super.key, required this.gstPercentage});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Map<String, dynamic>> history = [];
  final NumberFormat currencyFormat = NumberFormat.currency(
    symbol: '₹',
    decimalDigits: 2,
  );
  final DateFormat dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getStringList('calculation_history') ?? [];
    
    setState(() {
      history = historyJson.map((item) => jsonDecode(item) as Map<String, dynamic>).toList();
    });
  }

  Future<void> _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear History'),
        content: const Text('Are you sure you want to delete all calculation history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('calculation_history');
      _loadHistory();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('History cleared')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculation History'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 2,
        actions: history.isNotEmpty
            ? [
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: _clearHistory,
                  tooltip: 'Clear History',
                ),
              ]
            : null,
      ),
      body: history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: 64,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No calculation history',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your calculations will appear here',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: _loadHistory,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final item = history[index];
                  final timestamp = DateTime.parse(item['timestamp'] as String);
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      title: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${item['carat']}K - ${item['grams']}g',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            currencyFormat.format(item['totalPrice']),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 8),
                          Text('Rate: ${currencyFormat.format(item['goldRate'])}/gram'),
                          Text('Gold Value: ${currencyFormat.format(item['goldValue'])}'),
                          Text('Making: ${currencyFormat.format(item['makingCharges'])}'),
                          Text('GST: ${currencyFormat.format(item['gst'])}'),
                          const SizedBox(height: 4),
                          Text(
                            dateFormat.format(timestamp),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                      isThreeLine: true,
                    ),
                  );
                },
              ),
            ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  final double gstPercentage;
  final Function(double) onGstChanged;

  const SettingsPage({
    super.key,
    required this.gstPercentage,
    required this.onGstChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late double gstPercentage;

  @override
  void initState() {
    super.initState();
    gstPercentage = widget.gstPercentage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'GST Percentage',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${gstPercentage.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Slider(
                    value: gstPercentage,
                    min: 0.0,
                    max: 10.0,
                    divisions: 100,
                    label: '${gstPercentage.toStringAsFixed(1)}%',
                    onChanged: (value) {
                      setState(() {
                        gstPercentage = value;
                      });
                      widget.onGstChanged(value);
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          setState(() {
                            gstPercentage = 3.0;
                          });
                          widget.onGstChanged(3.0);
                        },
                        child: const Text('Reset to 3%'),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            gstPercentage = 5.0;
                          });
                          widget.onGstChanged(5.0);
                        },
                        child: const Text('Set to 5%'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'About',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Gold Jewellery Calculator',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Calculate gold jewellery prices with real-time rates, making charges, and customizable GST.',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CalculationResult {
  final double goldValue;
  final double makingCharges;
  final double gst;
  final double totalPrice;
  final double goldRate;
  final double grams;
  final int carat;
  final double purity;
  final DateTime timestamp;

  CalculationResult({
    required this.goldValue,
    required this.makingCharges,
    required this.gst,
    required this.totalPrice,
    required this.goldRate,
    required this.grams,
    required this.carat,
    required this.purity,
    required this.timestamp,
  });
}
