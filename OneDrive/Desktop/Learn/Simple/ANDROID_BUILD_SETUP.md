# Android App Build Setup

## ⚠️ Current Status

Android SDK is not installed. You need to set up Android development tools to build Android apps.

## 🚀 Quick Setup Options

### Option 1: Install Android Studio (Recommended - Easiest)

**Time:** ~30-60 minutes

1. **Download Android Studio:**
   - Visit: https://developer.android.com/studio
   - Download the Windows installer (~1 GB)
   - File: `android-studio-*.exe`

2. **Install Android Studio:**
   - Run the installer
   - Follow the setup wizard
   - It will automatically install:
     - Android SDK
     - Android SDK Platform-Tools
     - Android Emulator (optional)

3. **First Launch Setup:**
   - Open Android Studio
   - Complete the setup wizard
   - It will download additional components (~2-3 GB)
   - Accept licenses when prompted

4. **Verify Installation:**
   ```powershell
   flutter doctor
   ```
   Should show: `[√] Android toolchain - develop for Android devices`

5. **Accept Android Licenses:**
   ```powershell
   flutter doctor --android-licenses
   ```
   Press `y` to accept all licenses

6. **Build Android APK:**
   ```powershell
   .\build_android.bat
   # Or
   flutter build apk --release
   ```

### Option 2: Command Line Tools Only (Advanced)

If you don't want the full Android Studio IDE:

1. **Download Command Line Tools:**
   - Visit: https://developer.android.com/studio#command-tools
   - Download "Command line tools only"
   - Extract to: `C:\Android\cmdline-tools\`

2. **Set Environment Variables:**
   ```powershell
   # Set ANDROID_HOME
   [Environment]::SetEnvironmentVariable("ANDROID_HOME", "C:\Android", "User")
   
   # Add to PATH
   $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
   [Environment]::SetEnvironmentVariable("Path", "$currentPath;C:\Android\cmdline-tools\bin;C:\Android\platform-tools", "User")
   ```

3. **Install SDK Components:**
   ```powershell
   sdkmanager "platform-tools" "platforms;android-33" "build-tools;33.0.0"
   ```

4. **Restart terminal and verify:**
   ```powershell
   flutter doctor
   ```

## 📱 After Android Setup

Once Android SDK is installed, you can build:

### Build APK (for direct installation)
```powershell
.\build_android.bat
# Choose option 1
```

**Output:** `build\app\outputs\flutter-apk\app-release.apk`

### Build App Bundle (for Google Play Store)
```powershell
.\build_android.bat
# Choose option 2
```

**Output:** `build\app\outputs\bundle\release\app-release.aab`

## 🎯 Quick Build Commands

After setup is complete:

```powershell
# Build APK
flutter build apk --release

# Build App Bundle
flutter build appbundle --release

# Build for specific architecture (smaller file)
flutter build apk --release --split-per-abi
```

## ⏱️ Installation Time

- **Android Studio:** ~30-60 minutes (download + install)
- **First build:**** ~5-10 minutes (downloads Gradle, dependencies)
- **Subsequent builds:** ~1-2 minutes

## 💡 Recommendation

**Install Android Studio** - It's the easiest way and includes everything you need:
- Android SDK
- Build tools
- Emulator (for testing)
- Visual tools
- One-time setup

## 📚 Resources

- **Android Studio Download:** https://developer.android.com/studio
- **Flutter Android Setup:** https://docs.flutter.dev/get-started/install/windows#android-setup
- **Command Line Tools:** https://developer.android.com/studio#command-tools

---

**Once Android Studio is installed, run `.\build_android.bat` to create your Android app!** 📱

