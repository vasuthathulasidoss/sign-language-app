import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sign_language_recognition/models/gesture_model.dart';
import 'package:sign_language_recognition/models/translation_model.dart';
import 'package:sign_language_recognition/providers/gesture_provider.dart';
import 'package:sign_language_recognition/providers/language_provider.dart';
import 'package:sign_language_recognition/services/gesture_recognition_service.dart';
import 'package:sign_language_recognition/services/permission_service.dart';
import 'package:sign_language_recognition/services/tts_service.dart';
import 'package:sign_language_recognition/theme/app_theme.dart';
import 'package:sign_language_recognition/widgets/gesture_output_card.dart';

class DetectScreen extends StatefulWidget {
  const DetectScreen({Key? key}) : super(key: key);

  @override
  State<DetectScreen> createState() => _DetectScreenState();
}

class _DetectScreenState extends State<DetectScreen> {
  late GestureRecognitionService _gestureService;
  late PermissionService _permissionService;
  late TextToSpeechService _ttsService;

  bool _isCameraInitialized = false;
  bool _isRecording = false;
  CameraDescription? _frontCamera;

  @override
  void initState() {
    super.initState();
    _gestureService = GestureRecognitionService();
    _permissionService = PermissionService();
    _ttsService = TextToSpeechService();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      final hasCameraPermission =
          await _permissionService.requestCameraPermission();
      final hasMicPermission =
          await _permissionService.requestMicrophonePermission();

      if (!hasCameraPermission || !hasMicPermission) {
        _showPermissionDialog();
        return;
      }

      final cameras = await availableCameras();
      _frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      if (mounted) {
        await _gestureService.initializeCamera(_frontCamera!);
        setState(() {
          _isCameraInitialized = true;
        });
      }
    } catch (e) {
      print('Error initializing camera: $e');
      _showErrorDialog('Failed to initialize camera');
    }
  }

  void _toggleRecording() {
    setState(() {
      _isRecording = !_isRecording;
      _gestureService.setDetecting(_isRecording);
    });

    if (_isRecording) {
      _startGestureDetection();
    }
  }

  Future<void> _startGestureDetection() async {
    while (_isRecording) {
      try {
        final result = await _gestureService.detectGesture();

        if (mounted && _isRecording) {
          final gesture = result['gesture'] as String?;
          final confidence = result['confidence'] as double?;

          if (gesture != null && confidence != null) {
            context.read<GestureProvider>().setGesture(gesture, confidence);

            if (context.read<LanguageProvider>().voiceEnabled) {
              final translation = getTranslation(
                  gesture, context.read<LanguageProvider>().currentLanguage);
              await _ttsService.speak(
                translation,
                context.read<LanguageProvider>().currentLanguage,
              );
            }
          }
        }

        await Future.delayed(const Duration(milliseconds: 100));
      } catch (e) {
        print('Error detecting gesture: $e');
      }
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permission Required'),
        content: const Text(
            'Camera and microphone permissions are required for this app.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeCamera();
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _gestureService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gesture Detection'),
        elevation: 0,
      ),
      body: !_isCameraInitialized
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              children: [
                // Camera Preview
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.black,
                    child: _frontCamera != null
                        ? CameraPreview(_gestureService.cameraController)
                        : const Center(
                            child: Text(
                              'Camera not available',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                  ),
                ),

                // Control Panel
                Expanded(
                  flex: 1,
                  child: Container(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    padding: const EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 16,
                        children: [
                          // Model Selector
                          _buildModelSelector(),

                          // Control Buttons
                          Row(
                            spacing: 12,
                            children: [
                              // Start/Stop Button
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: _toggleRecording,
                                  icon: Icon(_isRecording
                                      ? Icons.stop
                                      : Icons.play_arrow),
                                  label: Text(_isRecording ? 'Stop' : 'Start'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _isRecording
                                        ? AppTheme.accentRed
                                        : AppTheme.accentGreen,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                  ),
                                ),
                              ),

                              // Voice Toggle
                              Consumer<LanguageProvider>(
                                builder: (context, langProvider, _) =>
                                    ElevatedButton.icon(
                                  onPressed: () => langProvider.toggleVoice(),
                                  icon: Icon(
                                    langProvider.voiceEnabled
                                        ? Icons.volume_up
                                        : Icons.volume_off,
                                  ),
                                  label: const Text('Voice'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: langProvider.voiceEnabled
                                        ? AppTheme.accentGreen
                                        : AppTheme.accentRed,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Language Toggle
                          _buildLanguageToggle(),

                          // Gesture Output Card
                          Consumer<GestureProvider>(
                            builder: (context, gestureProvider, _) {
                              if (gestureProvider.currentGesture == null) {
                                return Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.grey.withOpacity(0.3),
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      _isRecording
                                          ? 'Detecting gestures...'
                                          : 'Start detection to begin',
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                );
                              }

                              return GestureOutputCard(
                                gesture: gestureProvider.currentGesture!,
                                confidence: gestureProvider.confidence ?? 0,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildModelSelector() {
    return Consumer<GestureProvider>(
      builder: (context, gestureProvider, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: DropdownButton<String>(
          value: gestureProvider.selectedModel,
          isExpanded: true,
          underline: const SizedBox(),
          items: TRAINED_MODELS.map((model) {
            return DropdownMenuItem(
              value: model.id,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    model.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${(model.accuracy * 100).toStringAsFixed(0)}% • ${model.gesturesCount} gestures',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              gestureProvider.setModel(value);
            }
          },
        ),
      ),
    );
  }

  Widget _buildLanguageToggle() {
    return Consumer<LanguageProvider>(
      builder: (context, langProvider, _) => Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => langProvider.setLanguage('en'),
              style: ElevatedButton.styleFrom(
                backgroundColor: langProvider.currentLanguage == 'en'
                    ? AppTheme.accentBlue
                    : Colors.grey.withOpacity(0.3),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('🇬🇧 English'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () => langProvider.setLanguage('ta'),
              style: ElevatedButton.styleFrom(
                backgroundColor: langProvider.currentLanguage == 'ta'
                    ? AppTheme.accentOrange
                    : Colors.grey.withOpacity(0.3),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              child: const Text('🇮🇳 தமிழ்'),
            ),
          ),
        ],
      ),
    );
  }
}
