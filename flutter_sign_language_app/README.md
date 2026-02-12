# Sign Language Recognition - Flutter App

A Flutter application for real-time sign language recognition using MediaPipe Vision with support for English and Tamil languages.

## 📋 Features

✅ **Real-time Gesture Recognition** - Live detection using device camera
✅ **Multiple ML Models** - 5 pre-trained models with different accuracy levels
✅ **Bilingual Support** - English and Tamil translations + TTS
✅ **Voice Output** - Automatic text-to-speech in both languages
✅ **Beautiful UI** - Modern gradient buttons, cards, and animations
✅ **High Performance** - GPU-optimized MediaPipe inference
✅ **Android Optimized** - Full Android support with hardware acceleration

## 🏗️ Project Structure

```
flutter_sign_language_app/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── providers/
│   │   ├── gesture_provider.dart       # Gesture state management
│   │   └── language_provider.dart      # Language & voice settings
│   ├── screens/
│   │   ├── home_screen.dart            # Welcome & features
│   │   └── detect_screen.dart          # Gesture detection interface
│   ├── services/
│   │   ├── gesture_recognition_service.dart
│   │   ├── permission_service.dart
│   │   └── tts_service.dart
│   ├── models/
│   │   ├── gesture_model.dart          # Data models
│   │   └── translation_model.dart      # Translation mappings
│   ├── theme/
│   │   └── app_theme.dart              # UI theme (colors, fonts)
│   └── widgets/
│       └── gesture_output_card.dart    # Gesture display component
│
├── android/
│   ├── app/
│   │   ├── build.gradle                # App-level build config
│   │   └── src/main/
│   │       ├── AndroidManifest.xml     # App manifest
│   │       └── java/...                # Java/Android code
│   ├── build.gradle                    # Project-level build config
│   └── gradle.properties               # Gradle settings
│
├── pubspec.yaml                  # Dependencies & assets
└── README.md                    # This file
```

## 🚀 Getting Started

### Prerequisites

- Flutter 3.0+ ([Install Flutter](https://flutter.dev/docs/get-started/install))
- Android SDK (API level 21+)
- Xcode (for iOS, optional)
- 8GB+ RAM recommended for development

### Installation

1. **Navigate to project directory**
```bash
cd flutter_sign_language_app
```

2. **Install dependencies**
```bash
flutter pub get
```

3. **Get Flutter SDK version** (check compatibility)
```bash
flutter --version
```

### Running on Android

1. **Connect Android device or start emulator**
```bash
# List available devices
flutter devices

# For emulator (if not running)
flutter emulators --launch <emulator_id>
```

2. **Run the app**
```bash
flutter run
```

Or with verbose output for debugging:
```bash
flutter run -v
```

3. **Build release APK** (for distribution)
```bash
flutter build apk --release
```

## 📱 Permissions Required

The app requests the following permissions:
- **CAMERA** - For real-time gesture detection
- **RECORD_AUDIO** - For microphone input
- **READ_EXTERNAL_STORAGE** - For model files
- **WRITE_EXTERNAL_STORAGE** - For saving detection logs
- **INTERNET** - For potential backend services

> Note: Grant all permissions when prompted for full functionality.

## 🎨 UI/UX Architecture

### Color Scheme
```
Primary Purple:     #667eea → #764ba2
Accent Green:       #00D084 (Active/Recording)
Accent Red:         #FF6347 (Inactive/Stop)
Accent Blue:        #2196F3 (English)
Accent Orange:      #FF9800 (Tamil)
Accent Yellow:      #FFC107 (Confidence)
```

### Key Components

#### HomeScreen
- Welcome banner with app icon
- Feature highlights (4 cards)
- "Start Recognition" call-to-action button

#### DetectScreen
- Full-screen camera preview
- Model selector dropdown
- Control buttons (Start/Stop, Voice, Language)
- Gesture output card with confidence
- Animated gestures display

## 🔧 Configuration

### Available Models

```dart
1. Default Model
   - Language: English
   - Accuracy: 80%
   - Gestures: 30
   
2. Tamil Basic
   - Language: Tamil
   - Accuracy: 75%
   - Gestures: 20
   
3. Tamil Intermediate
   - Language: Tamil
   - Accuracy: 85%
   - Gestures: 50
   
4. Tamil Advanced
   - Language: Tamil
   - Accuracy: 92%
   - Gestures: 100+
   
5. Bilingual Mixed
   - Language: English & Tamil
   - Accuracy: 88%
   - Gestures: 80
```

### Language Settings

Settings are managed via `LanguageProvider`:

```dart
// Switch language
context.read<LanguageProvider>().setLanguage('en');  // English
context.read<LanguageProvider>().setLanguage('ta');  // Tamil

// Toggle voice
context.read<LanguageProvider>().toggleVoice();
```

## 🔊 Text-to-Speech

### Supported Languages
- **English** (en-US)
- **Tamil** (ta-IN)

### TTS Features
- Automatic language detection
- Adjustable speech rate
- Volume control
- Speaking state tracking

Usage:
```dart
final tts = TextToSpeechService();
await tts.speak('வணக்கம்', 'ta');  // Speak Tamil
```

## 📊 State Management

The app uses **Provider** for state management:

### GestureProvider
Manages gesture detection results:
```dart
- currentGesture: Currently detected gesture
- confidence: Detection confidence (0.0-1.0)
- selectedModel: Active ML model
- isDetecting: Recording status
```

### LanguageProvider
Manages language and voice settings:
```dart
- currentLanguage: 'en' or 'ta'
- voiceEnabled: Boolean for TTS toggle
```

## 📷 Camera Integration

The app uses the **camera** package for:
- Real-time camera feed
- Front camera selection
- Frame capture for inference
- Preview display

## 🧠 MediaPipe Integration

### Gesture Recognizer
- Real-time hand landmark detection
- Pre-trained models for gesture classification
- Confidence scoring
- Multi-hand support

### Performance
- 30+ FPS on modern devices
- GPU acceleration support
- Optimized for battery consumption

## 🛠️ Development

### Building Custom Models

The project includes data collection and training tools:
```bash
# Collect gesture training data
python collect_tamil_sign_data.py

# Train MediaPipe model
# (See MODEL_TRAINING_GUIDE.md in parent directory)
```

### Adding New Gestures

1. Update `translation_model.dart` with new gesture + translations
2. Add to training dataset
3. Retrain ML model
4. Update app code to recognize new gestures

### Debugging

Enable verbose logs:
```bash
flutter run -v
```

View logs:
```bash
flutter logs
```

Connect debugger:
```bash
Android Studio > Run > Debug...
```

## 📦 Dependencies

### Core
- `flutter` - UI framework
- `camera` - Camera access
- `provider` - State management
- `get` - Navigation & utils

### ML/Vision
- `google_ml_kit` - ML Kit integration
- `mediapipe` - MediaPipe vision tasks

### Utilities
- `flutter_tts` - Text-to-speech
- `permission_handler` - Permission management
- `sqflite` - Local database
- `image_picker` - Image selection

## 🚨 Troubleshooting

### Issue: App crashes on startup
**Solution**: Run `flutter clean` and reinstall dependencies
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: Camera not working
**Solution**: Ensure permissions are granted
```bash
flutter run --verbose
# Check for permission errors
```

### Issue: Gesture detection not working
**Solution**: Verify model files are in assets/models/
```bash
ls assets/models/
```

### Issue: TTS not speaking
**Solution**: Check device volume and language settings
```dart
// Manually test TTS
final tts = TextToSpeechService();
await tts.speak('Hello', 'en');
```

## 📈 Performance Optimization

### Tips
1. Use release mode for production:
   ```bash
   flutter run --release
   ```

2. Enable GPU acceleration in Android manifest

3. Use model quantization for smaller models

4. Limit detection frequency (process every Nth frame)

## 📄 License

This project is part of the Sign Language Recognition suite. See parent README.md for license information.

## 🤝 Contributing

To contribute:
1. Create a feature branch
2. Make changes
3. Test thoroughly
4. Submit pull request

## 📞 Support

For issues or questions:
1. Check troubleshooting section
2. Review error logs with `flutter run -v`
3. Check Flutter documentation

---

**Last Updated**: February 2026
**Flutter Version**: 3.0+
**Min Android SDK**: 21
**Target Android SDK**: 34
