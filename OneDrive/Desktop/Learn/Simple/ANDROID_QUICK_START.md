# Android App - Quick Start Guide

## ⚠️ Setup Required

To build Android apps, you need to install **Android Studio** first.

## 🚀 Step-by-Step Setup (30-60 minutes)

### Step 1: Download Android Studio

1. Visit: **https://developer.android.com/studio**
2. Click "Download Android Studio"
3. File size: ~1 GB
4. Save the installer

### Step 2: Install Android Studio

1. Run the installer (`android-studio-*.exe`)
2. Follow the installation wizard
3. Choose installation location (default is fine)
4. Install all components (SDK, Platform Tools, etc.)

### Step 3: First Launch Setup

1. **Open Android Studio**
2. **Setup Wizard will appear:**
   - Choose "Standard" installation
   - It will download Android SDK (~2-3 GB)
   - This takes 15-30 minutes
   - Wait for completion

3. **Accept Licenses:**
   - When prompted, accept all Android SDK licenses

### Step 4: Verify Installation

Open PowerShell in your project folder and run:

```powershell
.\setup_android.ps1
```

Or manually:
```powershell
flutter doctor
```

You should see:
```
[√] Android toolchain - develop for Android devices
```

### Step 5: Accept Android Licenses

```powershell
flutter doctor --android-licenses
```

Press `y` to accept all licenses.

### Step 6: Build Your Android App! 🎉

```powershell
.\build_android.bat
```

Choose:
- **Option 1:** APK (for direct installation)
- **Option 2:** App Bundle (for Google Play Store)

## 📱 After Building

### APK File Location:
```
build\app\outputs\flutter-apk\app-release.apk
```

### How to Distribute APK:

1. **Share the APK file:**
   - Upload to Google Drive, Dropbox, etc.
   - Or transfer via USB/email

2. **User Installation:**
   - Download APK on Android device
   - Enable "Install from unknown sources" in Settings
   - Tap APK to install
   - Done! ✅

## ⏱️ Time Estimate

- **Download:** 10-15 minutes (depends on internet)
- **Installation:** 10-15 minutes
- **SDK Download:** 15-30 minutes (first time)
- **Total:** ~30-60 minutes

## 💡 Tips

- **First build takes longer** (~5-10 minutes) - downloads Gradle and dependencies
- **Subsequent builds are faster** (~1-2 minutes)
- **You don't need to use Android Studio IDE** - just need the SDK
- **Can close Android Studio** after installation - Flutter uses the SDK

## 🎯 Quick Commands Reference

```powershell
# Check Android setup
.\setup_android.ps1

# Build APK
.\build_android.bat
# Or
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release

# Build smaller APK (split by architecture)
flutter build apk --release --split-per-abi
```

## ❓ Troubleshooting

### "Android SDK not found"
- Make sure Android Studio installation completed
- Restart terminal after installation
- Run `flutter doctor` to verify

### "License not accepted"
- Run: `flutter doctor --android-licenses`
- Press `y` for all licenses

### Build fails
- Check internet connection (needs to download dependencies)
- Run `flutter clean` then try again
- Check `ANDROID_BUILD_SETUP.md` for detailed help

## 📚 More Information

- **Full Setup Guide:** See `ANDROID_BUILD_SETUP.md`
- **Android Studio:** https://developer.android.com/studio
- **Flutter Android:** https://docs.flutter.dev/deployment/android

---

**Ready to start? Download Android Studio and follow the steps above!** 📱

