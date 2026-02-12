import 'package:flutter/material.dart';

class GestureProvider extends ChangeNotifier {
  String? _currentGesture;
  double? _confidence;
  String _selectedModel = 'default';
  bool _isDetecting = false;

  String? get currentGesture => _currentGesture;
  double? get confidence => _confidence;
  String get selectedModel => _selectedModel;
  bool get isDetecting => _isDetecting;

  void setGesture(String gesture, double confidence) {
    _currentGesture = gesture;
    _confidence = confidence;
    notifyListeners();
  }

  void setModel(String model) {
    if (model != _selectedModel) {
      _selectedModel = model;
      notifyListeners();
    }
  }

  void setDetecting(bool detecting) {
    if (detecting != _isDetecting) {
      _isDetecting = detecting;
      notifyListeners();
    }
  }

  void clearGesture() {
    _currentGesture = null;
    _confidence = null;
    notifyListeners();
  }
}
