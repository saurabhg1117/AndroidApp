# AndroidApp

Flutter application with automated Android APK builds using GitHub Actions.

## 🚀 Features

- Automated Android APK builds via GitHub Actions
- No Android Studio required
- Cloud-based builds
- Automatic APK generation on every push

## 📱 Building Android APK

The Android APK is automatically built using GitHub Actions whenever you push code to this repository.

### How to Get Your APK

1. Go to the **Actions** tab in this repository
2. Click on the latest workflow run
3. Download the `app-release.apk` from the Artifacts section

### Manual Build Trigger

You can also trigger a build manually:
1. Go to **Actions** → **Build Android APK**
2. Click **Run workflow**
3. Select your branch and click **Run workflow**

## 🛠️ Local Development

### Prerequisites
- Flutter SDK installed
- Dart SDK (comes with Flutter)

### Run Locally

```bash
# Get dependencies
flutter pub get

# Run on connected device/emulator
flutter run

# Build APK locally
flutter build apk --release
```

## 📦 Project Structure

```
├── lib/              # Main application code
├── android/          # Android-specific files
├── web/              # Web-specific files
├── windows/          # Windows-specific files
├── pubspec.yaml      # Dependencies and project config
└── .github/          # GitHub Actions workflows
```

## 🔧 GitHub Actions Workflow

The workflow automatically:
- Sets up Flutter environment
- Installs dependencies
- Builds release APK
- Uploads APK as artifact

See `.github/workflows/android.yml` for details.

## 📚 Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [GitHub Actions](https://docs.github.com/en/actions)
