# Deployment Guide - Gold Jewellery Calculator

This guide explains how to build and distribute your app to other machines.

## 🚀 Quick Build Commands

### Windows Desktop App
```powershell
.\build_windows.bat
# Or
flutter build windows --release
```

**Output:** `build\windows\x64\runner\Release\simple_app.exe`

### Web App
```powershell
.\build_web.bat
# Or
flutter build web --release
```

**Output:** `build\web\` (entire folder)

### Android App
```powershell
.\build_android.bat
# Or
flutter build apk --release        # For direct installation
flutter build appbundle --release  # For Play Store
```

**Output:** 
- APK: `build\app\outputs\flutter-apk\app-release.apk`
- Bundle: `build\app\outputs\bundle\release\app-release.aab`

### Build All Platforms
```powershell
.\build_all.ps1 -All
# Or specific platforms
.\build_all.ps1 -Windows -Web
```

## 📦 Distribution Methods

### 1. Windows Desktop Distribution

#### Option A: Simple Distribution (Portable)
1. **Build the app:**
   ```powershell
   flutter build windows --release
   ```

2. **Copy the Release folder:**
   - Location: `build\windows\x64\runner\Release\`
   - Contains: `simple_app.exe` and required DLLs

3. **Distribute:**
   - Zip the entire `Release` folder
   - Users extract and run `simple_app.exe`
   - No installation needed (portable)

#### Option B: Create Installer (Recommended)

**Using Inno Setup (Free):**
1. Download Inno Setup: https://jrsoftware.org/isdl.php
2. Create installer script (see `installer_script.iss` below)
3. Build installer

**Using NSIS (Free):**
1. Download NSIS: https://nsis.sourceforge.io/Download
2. Create installer script
3. Build installer

**Using WiX Toolset (Free):**
1. Download WiX: https://wixtoolset.org/
2. Create XML installer definition
3. Build MSI installer

#### Option C: Microsoft Store
1. Build Windows app
2. Create MSIX package: `flutter build windows --release`
3. Convert to MSIX (requires additional tools)
4. Submit to Microsoft Store

### 2. Web Distribution

#### Option A: Static Hosting (Easiest)

**GitHub Pages:**
```powershell
flutter build web --base-href "/gold-calculator/"
# Then push build/web/ to gh-pages branch
```

**Netlify:**
1. Build web app
2. Drag `build/web/` folder to Netlify
3. Get instant URL

**Vercel:**
1. Build web app
2. Deploy `build/web/` folder
3. Get instant URL

**Firebase Hosting:**
```powershell
npm install -g firebase-tools
firebase init hosting
# Point to build/web/
firebase deploy
```

#### Option B: Your Own Server
1. Build web app
2. Upload `build/web/` folder to your web server
3. Configure web server (Apache/Nginx)
4. Access via URL

### 3. Android Distribution

#### Option A: Direct APK Distribution
1. Build APK: `flutter build apk --release`
2. Share `app-release.apk` file
3. Users enable "Install from unknown sources"
4. Install APK directly

#### Option B: Google Play Store
1. Build App Bundle: `flutter build appbundle --release`
2. Create Google Play Developer account ($25 one-time)
3. Upload `app-release.aab` to Play Console
4. Complete store listing
5. Submit for review

#### Option C: Alternative Stores
- **Amazon Appstore**
- **Samsung Galaxy Store**
- **F-Droid** (open source)

## 📋 Step-by-Step: Windows Desktop Distribution

### Method 1: Portable App (Easiest)

1. **Build the app:**
   ```powershell
   flutter build windows --release
   ```

2. **Package for distribution:**
   - Navigate to: `build\windows\x64\runner\Release\`
   - Zip all files in this folder
   - Name it: `GoldCalculator_v1.0.0_Windows.zip`

3. **Distribute:**
   - Share the ZIP file
   - Users extract and run `simple_app.exe`
   - No installation required

### Method 2: Create Installer with Inno Setup

1. **Install Inno Setup:**
   - Download: https://jrsoftware.org/isdl.php
   - Install it

2. **Create installer script:**
   - Use the provided `installer_script.iss` template
   - Or use Inno Setup Compiler wizard

3. **Build installer:**
   - Open `installer_script.iss` in Inno Setup Compiler
   - Click "Build" → "Compile"
   - Get `GoldCalculator_Setup.exe`

4. **Distribute:**
   - Share the installer EXE
   - Users run installer
   - App appears in Start Menu

## 📋 Step-by-Step: Web Distribution

### Deploy to Netlify (5 minutes)

1. **Build web app:**
   ```powershell
   flutter build web --release
   ```

2. **Deploy:**
   - Go to https://app.netlify.com
   - Sign up (free)
   - Drag `build/web/` folder to Netlify
   - Get instant URL (e.g., `your-app.netlify.app`)

3. **Custom domain (optional):**
   - Add your domain in Netlify settings
   - Update DNS records

### Deploy to GitHub Pages

1. **Build with base href:**
   ```powershell
   flutter build web --base-href "/gold-calculator/"
   ```

2. **Deploy:**
   ```powershell
   cd build/web
   git init
   git add .
   git commit -m "Deploy"
   git branch -M gh-pages
   git remote add origin https://github.com/yourusername/yourrepo.git
   git push -u origin gh-pages
   ```

3. **Enable GitHub Pages:**
   - Go to repo Settings → Pages
   - Select `gh-pages` branch
   - Access at: `https://yourusername.github.io/gold-calculator/`

## 📋 Step-by-Step: Android Distribution

### Direct APK Distribution

1. **Build APK:**
   ```powershell
   flutter build apk --release
   ```

2. **Share APK:**
   - Location: `build\app\outputs\flutter-apk\app-release.apk`
   - Upload to Google Drive, Dropbox, or your website
   - Share download link

3. **User Installation:**
   - Download APK on Android device
   - Enable "Install from unknown sources"
   - Tap APK to install

### Google Play Store

1. **Create Developer Account:**
   - Visit: https://play.google.com/console
   - Pay $25 one-time fee
   - Complete account setup

2. **Build App Bundle:**
   ```powershell
   flutter build appbundle --release
   ```

3. **Create App Listing:**
   - App name, description, screenshots
   - Privacy policy URL
   - App icon and feature graphic

4. **Upload and Publish:**
   - Upload `app-release.aab`
   - Complete content rating
   - Submit for review

## 🔧 Build Configuration

### Update App Version

Edit `pubspec.yaml`:
```yaml
version: 1.0.1+2  # version+build_number
```

### App Icons

**Windows:**
- Replace: `windows\runner\resources\app_icon.ico`
- Use online converter: https://convertio.co/png-ico/

**Android:**
- Update: `android\app\src\main\res\mipmap-*\ic_launcher.png`
- Use: https://www.appicon.co/ or Android Studio

**Web:**
- Update: `web\icons\Icon-*.png`
- Generate icons: https://www.pwabuilder.com/imageGenerator

### App Name

**Windows:**
- Edit: `windows\CMakeLists.txt` → `set(BINARY_NAME "your_app_name")`

**Android:**
- Edit: `android\app\src\main\AndroidManifest.xml` → `android:label`

**Web:**
- Edit: `web\index.html` → `<title>` and `web\manifest.json` → `name`

## 📝 Distribution Checklist

### Before Distribution:

- [ ] Update version in `pubspec.yaml`
- [ ] Test app on target platform
- [ ] Update app icons
- [ ] Update app name/description
- [ ] Remove debug code
- [ ] Test all features
- [ ] Build release version
- [ ] Test installer (if applicable)
- [ ] Create user documentation (optional)

### For Windows:
- [ ] Build release: `flutter build windows --release`
- [ ] Test on clean Windows machine
- [ ] Create installer (optional)
- [ ] Package or create installer

### For Web:
- [ ] Build web: `flutter build web --release`
- [ ] Test in different browsers
- [ ] Deploy to hosting service
- [ ] Test on mobile devices

### For Android:
- [ ] Build APK/Bundle: `flutter build apk --release`
- [ ] Test on Android device
- [ ] Sign APK (for Play Store)
- [ ] Upload to store or share APK

## 🎯 Quick Reference

| Platform | Build Command | Output Location | Distribution |
|----------|--------------|-----------------|--------------|
| Windows | `flutter build windows --release` | `build\windows\x64\runner\Release\` | ZIP or Installer |
| Web | `flutter build web --release` | `build\web\` | Hosting service |
| Android | `flutter build apk --release` | `build\app\outputs\flutter-apk\` | APK or Play Store |

## 📚 Additional Resources

- **Flutter Build Docs:** https://docs.flutter.dev/deployment
- **Windows Deployment:** https://docs.flutter.dev/deployment/windows
- **Web Deployment:** https://docs.flutter.dev/deployment/web
- **Android Deployment:** https://docs.flutter.dev/deployment/android

---

**Ready to distribute? Run the build scripts and follow the steps above!** 🚀

