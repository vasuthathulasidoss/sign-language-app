import 'package:flutter_tts/flutter_tts.dart';

class TextToSpeechService {
  static final TextToSpeechService _instance = TextToSpeechService._internal();
  late FlutterTts _flutterTts;
  bool _isSpeaking = false;

  factory TextToSpeechService() {
    return _instance;
  }

  TextToSpeechService._internal() {
    _flutterTts = FlutterTts();
    _initTTS();
  }

  Future<void> _initTTS() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  bool get isSpeaking => _isSpeaking;

  Future<void> speak(String text, String language) async {
    if (_isSpeaking) {
      await stop();
    }

    try {
      _isSpeaking = true;

      if (language == 'ta') {
        await _flutterTts.setLanguage('ta-IN');
      } else {
        await _flutterTts.setLanguage('en-US');
      }

      await _flutterTts.speak(text);
    } catch (e) {
      print('Error speaking: $e');
      _isSpeaking = false;
    }
  }

  Future<void> stop() async {
    await _flutterTts.stop();
    _isSpeaking = false;
  }

  Future<void> pause() async {
    await _flutterTts.pause();
  }
}
