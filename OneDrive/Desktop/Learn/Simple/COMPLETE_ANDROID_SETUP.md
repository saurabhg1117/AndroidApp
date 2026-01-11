# Complete Android Studio Setup

## ⚠️ Android SDK Not Found

Android Studio is installed, but the SDK setup needs to be completed.

## 🚀 Quick Setup Steps

### Step 1: Open Android Studio

1. **Launch Android Studio** from Start Menu
2. **First Launch:**
   - Setup Wizard will appear
   - Choose "Standard" installation type
   - Click "Next" and follow the wizard
   - It will download Android SDK (~2-3 GB)
   - **This takes 15-30 minutes** - be patient!

3. **Wait for SDK Download:**
   - You'll see progress bars
   - Don't close Android Studio
   - Wait until "Finish" button appears

### Step 2: Find SDK Location

After setup completes:

1. **In Android Studio:**
   - Go to: **File → Settings** (or **Configure → Settings**)
   - Navigate to: **Appearance & Behavior → System Settings → Android SDK**
   - Look for **"Android SDK Location"** (usually: `C:\Users\YourName\AppData\Local\Android\Sdk`)

2. **Copy the SDK path**

### Step 3: Configure Flutter

Open PowerShell in your project folder and run:

```powershell
# Replace YOUR_SDK_PATH with the path from Step 2
flutter config --android-sdk YOUR_SDK_PATH
```

**Example:**
```powershell
flutter config --android-sdk C:\Users\saura\AppData\Local\Android\Sdk
```

### Step 4: Accept Licenses

```powershell
flutter doctor --android-licenses
```

Press `y` to accept all licenses.

### Step 5: Verify Setup

```powershell
flutter doctor
```

Should show:
```
[√] Android toolchain - develop for Android devices
```

### Step 6: Build Android App! 🎉

```powershell
.\build_android.bat
```

## 🔍 Alternative: Find SDK Automatically

If Android Studio is already configured, try:

1. **Restart your terminal** (important!)
2. **Run:**
   ```powershell
   flutter doctor
   ```
   Flutter might auto-detect the SDK after restart

## 📝 Common SDK Locations

Check these locations manually:

- `C:\Users\YourName\AppData\Local\Android\Sdk`
- `C:\Android\Sdk`
- `C:\Program Files\Android\Sdk`

To check in PowerShell:
```powershell
Test-Path "C:\Users\$env:USERNAME\AppData\Local\Android\Sdk"
```

## ⏱️ Time Estimate

- **SDK Download:** 15-30 minutes (first time only)
- **Configuration:** 2-3 minutes
- **First Build:** 5-10 minutes

## 💡 Tips

- **Don't skip the setup wizard** - SDK won't be installed
- **Keep Android Studio open** during SDK download
- **Restart terminal** after setting environment variables
- **Be patient** - first setup takes time

---

**After completing Android Studio setup, run the configuration steps above!** 📱

