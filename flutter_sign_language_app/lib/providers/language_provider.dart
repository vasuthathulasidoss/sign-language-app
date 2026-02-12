import 'package:flutter/material.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'en';
  bool _voiceEnabled = true;

  String get currentLanguage => _currentLanguage;
  bool get voiceEnabled => _voiceEnabled;

  void setLanguage(String language) {
    if (language != _currentLanguage) {
      _currentLanguage = language;
      notifyListeners();
    }
  }

  void toggleVoice() {
    _voiceEnabled = !_voiceEnabled;
    notifyListeners();
  }

  String getTranslation(String key) {
    final translations = {
      'en': {
        'start': 'Start',
        'stop': 'Stop',
        'detecting': 'Detecting...',
        'language': 'Language',
        'voice': 'Voice',
        'model': 'Model',
        'accuracy': 'Accuracy',
        'confidence': 'Confidence',
      },
      'ta': {
        'start': 'தொடங்கு',
        'stop': 'நிறுத்து',
        'detecting': 'கண்டறிதல்...',
        'language': 'மொழி',
        'voice': 'குரல்',
        'model': 'மாதிரி',
        'accuracy': 'கணிப்பு துல்லியம்',
        'confidence': 'நம்பிக்கை',
      },
    };

    return translations[_currentLanguage]?[key] ?? key;
  }
}
