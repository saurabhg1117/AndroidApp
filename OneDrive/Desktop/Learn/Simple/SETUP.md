# Setup Guide for Gold Jewellery Calculator

## Step 1: Install Flutter

### For Windows:

1. **Download Flutter SDK:**
   - Visit: https://docs.flutter.dev/get-started/install/windows
   - Download the latest Flutter SDK zip file
   - Extract it to a location like `C:\src\flutter` (avoid spaces in path)

2. **Add Flutter to PATH:**
   - Search for "Environment Variables" in Windows
   - Edit "Path" in System variables
   - Add: `C:\src\flutter\bin` (or your Flutter installation path)

3. **Verify Installation:**
   ```powershell
   flutter doctor
   ```

4. **Install Additional Tools (if needed):**
   - Android Studio (for Android development)
   - VS Code with Flutter extension (optional but recommended)
   - Chrome (for web development - usually already installed)

## Step 2: Install Dependencies

Once Flutter is installed, run:

```bash
flutter pub get
```

This will install all required packages:
- `http` - For API calls
- `intl` - For currency formatting
- `shared_preferences` - For local storage
- `share_plus` - For sharing functionality

## Step 3: Run the App

### For Web (Easiest to start):
```bash
flutter run -d chrome
```

### For Android:
```bash
flutter run -d android
```

### For Windows Desktop:
```bash
flutter run -d windows
```

## Quick Setup Script

Run `setup.ps1` (PowerShell) or `setup.bat` (Command Prompt) to check your setup.

## Troubleshooting

### Flutter not recognized:
- Make sure Flutter is added to your PATH
- Restart your terminal/IDE after adding to PATH
- Verify with: `flutter --version`

### Dependencies not installing:
- Check internet connection
- Run `flutter pub cache repair` if needed
- Try `flutter clean` then `flutter pub get`

### Web not working:
- Enable web support: `flutter config --enable-web`
- Make sure Chrome is installed

### Android not working:
- Install Android Studio
- Run `flutter doctor` to see what's missing
- Accept Android licenses: `flutter doctor --android-licenses`

## Need Help?

- Flutter Documentation: https://flutter.dev/docs
- Flutter Community: https://flutter.dev/community

