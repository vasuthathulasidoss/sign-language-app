# Flutter Android Setup Guide

Complete step-by-step guide to set up and run the Sign Language Recognition Flutter app on Android devices.

## 📋 Prerequisites

### System Requirements
- **OS**: Windows 10/11, macOS 10.14+, or Linux
- **RAM**: 8GB minimum (16GB recommended)
- **Storage**: 20GB free space
- **Internet**: Stable connection for downloads

### Required Software

#### 1. Flutter SDK
**Download**: https://flutter.dev/docs/get-started/install

**Installation Steps**:
```bash
# 1. Extract Flutter to a location (e.g., C:\flutter)

# 2. Add Flutter to PATH
# Windows: Add C:\flutter\bin to System Environment Variables
# Mac/Linux: Add to ~/.bashrc or ~/.zshrc
export PATH="$PATH:/path/to/flutter/bin"

# 3. Verify installation
flutter doctor
```

#### 2. Android Studio
**Download**: https://developer.android.com/studio

**Installation**:
1. Install Android Studio
2. Launch Android Studio
3. Configure SDK Manager:
   - Go to Tools > SDK Manager
   - Install Android SDK (API 34)
   - Install Android SDK Build Tools (v34.0.0+)
   - Install Android Emulator
   - Install Android SDK Platform Tools

#### 3. Java Development Kit (JDK)
**Required**: JDK 11 or later

**Verify Installation**:
```bash
java -version
```

### Verify Setup
```bash
flutter doctor
```

Expected output:
```
✓ Flutter (Channel stable, 3.x.x)
✓ Android toolchain - develop for Android devices (Android SDK version 34.x.x)
✓ Android Studio (version 2023.x.x)
✓ VS Code (with Flutter extension)
✓ Android SDK Build-Tools (34.0.0)
✓ Dart (version 3.x.x)
```

## 🔧 Project Setup

### 1. Extract Project
```bash
cd Sign-Language-Recognition-Using-Mediapipe-and-React-main
cd flutter_sign_language_app
```

### 2. Get Dependencies
```bash
flutter pub get
```

### 3. Create Android Emulator (First Time)

**Using Android Studio**:
1. Open Android Studio
2. Tools > Device Manager
3. Create Virtual Device
4. Select device (e.g., Pixel 6)
5. Select Android version (API 30+)
6. Finish and launch

**Or via Command Line**:
```bash
flutter emulators
flutter emulators --launch <emulator_name>
```

### 4. Connect Physical Device (Optional)

**Requirements**:
- Android phone (API 21+)
- USB cable
- USB debugging enabled

**Enable USB Debugging**:
1. Open Settings
2. Developer Options (tap Build Number 7 times)
3. Enable USB Debugging
4. Connect via USB

**Verify Connection**:
```bash
flutter devices
```

## 🚀 Running the App

### Basic Run
```bash
flutter run
```

### Run with Options
```bash
# Verbose mode (see detailed logs)
flutter run -v

# Release mode (optimized, no debug)
flutter run --release

# Target specific device
flutter run -d <device_id>

# Skip build cache
flutter run --no-fast-start
```

## 📦 Building Packages

### Build Android APK

**Debug APK** (for testing):
```bash
flutter build apk --debug
# Output: build/app/outputs/apk/debug/app-debug.apk
```

**Release APK** (for distribution):
```bash
flutter build apk --release
# Output: build/app/outputs/apk/release/app-release.apk
```

**App Bundle** (for Google Play):
```bash
flutter build appbundle
# Output: build/app/outputs/bundle/release/app-release.aab
```

### Install APK on Device
```bash
flutter install
# Or manually
adb install build/app/outputs/apk/debug/app-debug.apk
```

## 🔑 Android App Signing

### Generate Signing Key (First Time)
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10950 -alias upload
```

**Configuration**:
Create `android/key.properties`:
```properties
storePassword=STORE_PASSWORD
keyPassword=KEY_PASSWORD
keyAlias=upload
storeFile=../upload-keystore.jks
```

### Update Build Configuration
Edit `android/app/build.gradle`:
```gradle
android {
    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile file(keystoreProperties['storeFile'])
            storePassword keystoreProperties['storePassword']
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

## 📍 Common Paths

### Important Directories
```
Windows:
C:\Users\<username>\AppData\Local\Android\sdk
C:\Users\<username>\.gradle
C:\Users\<username>\flutter

Mac/Linux:
~/Library/Android/sdk
~/.gradle
~/flutter
```

### Key Files
```
pubspec.yaml              - Dependencies
android/app/build.gradle  - Android config
android/AndroidManifest.xml - App manifest
lib/main.dart            - App entry point
```

## 🧪 Development Workflow

### Hot Reload (During Development)
```bash
# While app is running
flutter run

# In terminal, press 'r' for hot reload
# Press 'R' for hot restart
```

### Debug Mode
```bash
# Run with debugger attached
flutter run

# Use VS Code Debug Console to inspect state
# Or Android Studio Debugger
```

### Testing
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run integration tests
flutter test integration_test/
```

## 🐛 Debugging

### View Logs
```bash
flutter logs
```

### Debug with Android Studio
1. Open project in Android Studio
2. Run > Debug
3. Use debugger tools for breakpoints, inspections

### Debug with VS Code
1. Install Flutter extension
2. Press F5 to debug
3. Use Debug Console for breakpoints

### Common Debug Commands
```bash
# Show device info
adb shell getprop ro.build.version.sdk

# Clear app data
adb shell pm clear com.example.sign_language_recognition

# Uninstall app
adb uninstall com.example.sign_language_recognition

# View device screen
adb shell screenrecord /sdcard/recording.mp4
```

## ⚙️ Performance Optimization

### Enable Release Mode
```bash
# Release builds are 10-100x faster
flutter run --release
```

### Optimize Build Size
```gradle
// In android/app/build.gradle
android {
    bundle {
        density {
            enableSplit = true
        }
        abi {
            enableSplit = true
        }
    }
}
```

### Clear Cache
```bash
flutter clean
flutter pub get
flutter run --release
```

## 🚨 Troubleshooting

### "Flutter not found"
```bash
# Add Flutter to PATH
# Windows: System Properties > Environment Variables
# Add: C:\flutter\bin

# Verify
flutter --version
```

### "Android SDK not found"
```bash
# Set Android SDK path
export ANDROID_SDK_ROOT=/path/to/sdk
export PATH=$PATH:$ANDROID_SDK_ROOT/emulator
export PATH=$PATH:$ANDROID_SDK_ROOT/tools
```

### "Gradle sync failed"
```bash
# Solution 1: Clean project
flutter clean
flutter pub get

# Solution 2: Update Gradle wrapper
cd android
./gradlew --version
./gradlew clean

# Solution 3: Check Java version
java -version  # Should be 11+
```

### "Device not found"
```bash
# List devices
flutter devices

# Restart adb
adb kill-server
adb start-server

# Check USB connection
adb devices
```

### "Emulator very slow"
```bash
# Solution: Enable GPU acceleration
# Android Studio > Virtual Device Configuration
# Advanced Settings > GPU emulation: Host
```

### "Out of memory error"
```bash
# Increase Gradle memory
# Create/update gradle.properties
org.gradle.jvmargs=-Xmx4096m
```

## 📚 Useful Commands Reference

```bash
# Device Management
flutter devices                    # List connected devices
flutter emulators                  # List emulators
flutter emulators --launch <id>   # Launch emulator

# Build Management
flutter pub get                    # Get dependencies
flutter clean                      # Clean build artifacts
flutter build apk                  # Build APK
flutter build appbundle            # Build App Bundle

# Running
flutter run                        # Run on connected device
flutter run -v                     # Verbose output
flutter run --release              # Release mode

# Installation
flutter install                    # Install app on device
adb install <path.apk>             # Install APK directly

# Debugging
flutter logs                       # View app logs
flutter run --verbose              # Detailed rebuild info

# Testing
flutter test                       # Run unit tests
flutter drive                      # Run integration tests

# IDE Setup
flutter config --android-studio-dir=/path
flutter config --android-sdk=/path
```

## 🔗 Useful Links

- **Flutter Documentation**: https://flutter.dev/docs
- **Android Development**: https://developer.android.com/docs
- **Dart Language**: https://dart.dev/guides
- **MediaPipe**: https://mediapipe.dev
- **Firebase (if using)**: https://firebase.google.com/docs

## ✅ Checklist for First Run

- [ ] Flutter SDK installed
- [ ] Android Studio installed
- [ ] Android SDK (API 30+) installed
- [ ] Java JDK 11+ installed
- [ ] `flutter doctor` shows all ✓
- [ ] Emulator or device connected
- [ ] Project dependencies installed (`flutter pub get`)
- [ ] App runs without errors (`flutter run`)
- [ ] Permissions granted on device
- [ ] Camera feed displays
- [ ] Gesture detection works

## 📞 Getting Help

1. **Official Flutter Issues**: https://github.com/flutter/flutter/issues
2. **Stack Overflow**: Tag with `flutter` and `android`
3. **Flutter Community**: Discord, Reddit r/flutterdev
4. **Android Studio Debugger**: Use built-in tools

---

**Last Updated**: February 2026
**Tested on**: Flutter 3.7+, Android API 21-34
**Devices**: Pixel 4/5/6, Samsung devices, Emulator
