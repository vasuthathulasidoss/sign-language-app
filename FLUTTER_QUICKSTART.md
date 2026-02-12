# Flutter App - Quick Start Guide

Get the Sign Language Recognition Flutter app running in 5 minutes!

## ⚡ Ultra-Quick Setup (5 minutes)

### Step 1: Install Flutter (First Time Only)
```bash
# Download from https://flutter.dev/docs/get-started/install
# Extract to C:\flutter (or ~/flutter on Mac/Linux)
# Add C:\flutter\bin to PATH

# Verify
flutter --version
```

### Step 2: Prepare Android
```bash
# Install Android Studio from https://developer.android.com/studio
# Launch emulator or connect Android device
```

### Step 3: Run the App
```bash
# Navigate to project
cd flutter_sign_language_app

# Get dependencies
flutter pub get

# Run!
flutter run
```

**That's it!** 🎉 The app should launch in 30-60 seconds.

---

## 📱 Running Options

### Run on Emulator
```bash
flutter run
# App auto-launches on running emulator
```

### Run on Physical Device
```bash
# 1. Enable USB Debugging on phone (Settings > Developer Options)
# 2. Connect via USB cable
# 3. Run
flutter run
```

### Run in Release Mode (Faster)
```bash
flutter run --release
```

---

## 🎯 What to Expect on First Launch

1. **Splash Screen** → Shows app name and logo
2. **Home Screen** → Welcome page with features
3. **Start Recognition Button** → Click to begin
4. **Camera Feed** → Real-time gesture detection
5. **Detected Gesture** → Shown in beautiful card

---

## 🎮 How to Use

### Detection Screen
1. **Start Button** → Begin detecting gestures
2. **Model Selector** → Choose different ML models
3. **Voice Toggle** → Enable/disable audio output
4. **Language Toggle** → Switch English ↔ Tamil
5. **Gesture Display** → Shows detected signs + confidence

---

## 🎨 Features to Try

### 1. Real-time Detection
```
→ Start recording
→ Make hand gestures to camera
→ App detects and displays gestures
→ Voice speaks the gesture name
```

### 2. Language Switching
```
→ Click "English" button (blue) for English
→ Click "தமிழ்" button (orange) for Tamil
→ Output text and voice changes
```

### 3. Model Selection
```
→ Dropdown shows 5 different models
→ Each model has different accuracy/gestures
→ Select to change detection model
```

### 4. Voice On/Off
```
→ Green button = Voice enabled
→ Red button = Voice disabled
→ Toggle to control TTS
```

---

## ⌨️ Keyboard Shortcuts (While Running)

```
r    → Hot Reload (refresh UI)
R    → Hot Restart (rebuild app)
q    → Quit app
p    → Toggle debug paint
i    → Toggle widget inspector
h    → Help menu
w    → Clear screen
```

---

## 🔍 Monitor App Performance

### View Logs
```bash
flutter logs
```

### Show Performance Overlay
```bash
# While app running, press 'P' to toggle
# Shows FPS, memory usage, etc.
```

### Debug Mode
```bash
# With verbose output
flutter run -v

# Shows detailed build process
```

---

## 🧹 Common Issues & Quick Fixes

### Issue: App won't start
**Fix**:
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: Camera not working
**Fix**: Grant permissions when prompted
```bash
# Or manually check permissions
# Settings → Apps → Sign Language Recognition → Permissions
```

### Issue: Gesture detection not working
**Fix**: Ensure lighting is good and hands are visible in camera

### Issue: Voice not working
**Fix**: Check device volume and ensure TTS is enabled

### Issue: Slow performance
**Fix**:
```bash
flutter run --release
```

---

## 📁 Project Structure (Quick Reference)

```
flutter_sign_language_app/
├── lib/
│   ├── main.dart                 ← App starts here
│   ├── screens/
│   │   ├── home_screen.dart      ← Welcome page
│   │   └── detect_screen.dart    ← Detection interface
│   └── models/                   ← Data & configs
├── android/                      ← Android-specific files
├── pubspec.yaml                  ← Dependencies
└── README.md                     ← Full documentation
```

---

## 📱 Device Requirements

✓ **Android 5.0+** (API 21+)
✓ **Camera** - Automatic detection
✓ **Microphone** - For voice output
✓ **RAM** - 2GB minimum
✓ **Storage** - 100MB for app

---

## 🎓 Next Steps

### After First Run

1. **Explore Models**
   - Try different models in dropdown
   - Notice accuracy differences
   - See gesture count variations

2. **Test Languages**
   - Switch to Tamil
   - Listen to Tamil voice output
   - Notice gesture translations

3. **Practice Gestures**
   - Learn basic sign language
   - Test recognition accuracy
   - Adjust lighting if needed

4. **Customize (Optional)**
   - Edit app theme colors in `lib/theme/app_theme.dart`
   - Add new gestures to `models/translation_model.dart`
   - Modify UI in screens

---

## 🚀 Build and Share

### Build APK (for sharing)
```bash
flutter build apk --release
# Creates: build/app/outputs/apk/release/app-release.apk
```

### Install APK on Another Device
```bash
adb install app-release.apk
```

---

## 📞 Need Help?

1. **Check Full Docs**: Read `README.md` in flutter_sign_language_app/
2. **Setup Guide**: See `../FLUTTER_ANDROID_SETUP.md`
3. **Google**: Search "flutter [issue]"
4. **Logs**: Run with `flutter run -v` to see details

---

## ✨ Tips & Tricks

### Hot Reload for Development
```bash
flutter run
# Edit code, save file
# Press 'r' in terminal → instant update!
```

### Test on Multiple Devices
```bash
flutter run -d <device_id>
flutter run -d emulator-5554  # Emulator
flutter run -d <phone_serial> # Physical phone
```

### Capture Screenshot
```bash
flutter screenshot
# Creates: flutter_01.png, flutter_02.png, etc.
```

### Profile App Performance
```bash
flutter run --profile
# Better than release, can still debug
```

---

## 🎯 Recommended First-Time Actions

1. ✅ Run the app successfully
2. ✅ Grant camera & microphone permissions
3. ✅ Test English gesture detection
4. ✅ Test Tamil language switching
5. ✅ Adjust lighting for better detection
6. ✅ Try different models
7. ✅ Use voice output with different languages
8. ✅ Build APK to share with others

---

## 📊 App Features at a Glance

| Feature | Status | Notes |
|---------|--------|-------|
| Real-time detection | ✅ | 30+ FPS |
| English support | ✅ | Full TTS |
| Tamil support | ✅ | Full TTS |
| Multiple models | ✅ | 5 models |
| Model switching | ✅ | Live change |
| Voice output | ✅ | Toggleable |
| Confidence display | ✅ | Real-time |
| Beautiful UI | ✅ | Modern design |
| Android optimized | ✅ | GPU accelerated |

---

**Ready? Let's go! Run `flutter run` and enjoy! 🚀**

---

**Last Updated**: February 2026
**Time to First Run**: ~5 minutes
**Difficulty**: Beginner-friendly
