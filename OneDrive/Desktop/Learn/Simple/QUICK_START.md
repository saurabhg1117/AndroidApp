# Quick Start Guide

## ✅ What's Been Done

Your Gold Jewellery Calculator app is ready! All files have been created:

- ✅ Complete Flutter app with gold calculator
- ✅ Calculation history feature
- ✅ Share functionality
- ✅ Customizable GST settings
- ✅ Setup scripts for easy installation
- ✅ Documentation

## 🚀 Next Steps

### Step 1: Install Flutter

Since Flutter is not currently installed, you need to install it first:

1. **Download Flutter:**
   - Visit: https://docs.flutter.dev/get-started/install/windows
   - Download the latest Flutter SDK zip file

2. **Extract Flutter:**
   - Extract to `C:\src\flutter` (or any location without spaces)
   - Avoid locations like `C:\Program Files` (spaces cause issues)

3. **Add to PATH:**
   - Press `Win + X` and select "System"
   - Click "Advanced system settings"
   - Click "Environment Variables"
   - Under "System variables", find "Path" and click "Edit"
   - Click "New" and add: `C:\src\flutter\bin` (or your Flutter path)
   - Click "OK" on all dialogs

4. **Restart Terminal:**
   - Close and reopen your terminal/IDE
   - This is important for PATH changes to take effect

### Step 2: Run Setup Script

After installing Flutter and restarting your terminal:

**PowerShell:**
```powershell
.\setup.ps1
```

**Command Prompt:**
```cmd
setup.bat
```

This will:
- Check if Flutter is installed correctly
- Run `flutter doctor` to check dependencies
- Install all required packages (`flutter pub get`)

### Step 3: Run the App

Once setup is complete, run the app:

**PowerShell:**
```powershell
.\run.ps1              # Runs on Chrome (web)
.\run.ps1 -Platform android   # Runs on Android
.\run.ps1 -Platform windows   # Runs on Windows
```

**Command Prompt:**
```cmd
run.bat                 # Runs on Chrome
```

**Or manually:**
```bash
flutter run -d chrome    # Web
flutter run -d android   # Android
flutter run -d windows   # Windows
```

## 📱 What the App Does

1. **Calculator Tab:**
   - Enter gold rate (auto-fetches or manual)
   - Select carat (18K, 20K, 22K)
   - Enter weight in grams
   - Enter making charges
   - Calculate total price with GST

2. **History Tab:**
   - View all previous calculations
   - See timestamps and details
   - Clear history if needed

3. **Settings Tab:**
   - Adjust GST percentage (0-10%)
   - Quick presets (3%, 5%)

## 🔧 Troubleshooting

### Flutter not found after installation:
- Make sure you restarted your terminal
- Verify PATH: `echo $env:PATH` (PowerShell) or `echo %PATH%` (CMD)
- Check Flutter location: `where flutter` (PowerShell) or `where.exe flutter` (CMD)

### Dependencies not installing:
- Check internet connection
- Run `flutter pub cache repair`
- Try `flutter clean` then `flutter pub get`

### Web not working:
- Enable web: `flutter config --enable-web`
- Make sure Chrome is installed

## 📚 More Information

- **Detailed Setup:** See [SETUP.md](SETUP.md)
- **Full Documentation:** See [README.md](README.md)
- **Flutter Docs:** https://flutter.dev/docs

## ✨ Features Summary

- ✅ Cross-platform (Web, Android, iOS, Windows, macOS, Linux)
- ✅ Real-time gold rate fetching
- ✅ Calculation history
- ✅ Share functionality
- ✅ Customizable GST
- ✅ Beautiful Material Design 3 UI

---

**Ready to start? Install Flutter and run `.\setup.ps1`!** 🚀

