import 'package:flutter/material.dart';
import 'package:sign_language_recognition/models/translation_model.dart';
import 'package:sign_language_recognition/theme/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:sign_language_recognition/providers/language_provider.dart';

class GestureOutputCard extends StatefulWidget {
  final String gesture;
  final double confidence;

  const GestureOutputCard({
    Key? key,
    required this.gesture,
    required this.confidence,
  }) : super(key: key);

  @override
  State<GestureOutputCard> createState() => _GestureOutputCardState();
}

class _GestureOutputCardState extends State<GestureOutputCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, langProvider, _) {
        final translation =
            getTranslation(widget.gesture, langProvider.currentLanguage);
        final confidencePercent = (widget.confidence * 100).toStringAsFixed(0);

        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.5),
            end: Offset.zero,
          ).animate(_animationController),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primaryPurple,
                  AppTheme.secondaryPurple,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPurple.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  '🎯 Detected Sign',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),
                Text(
                  translation,
                  style: Theme.of(context).textTheme.displayMedium!.copyWith(
                        color: Colors.white,
                        fontSize: 36,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: langProvider.currentLanguage == 'ta'
                            ? AppTheme.accentOrange.withOpacity(0.3)
                            : AppTheme.accentBlue.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: langProvider.currentLanguage == 'ta'
                              ? AppTheme.accentOrange
                              : AppTheme.accentBlue,
                        ),
                      ),
                      child: Text(
                        langProvider.currentLanguage == 'ta'
                            ? 'தமிழ் (TAMIL)'
                            : 'ENGLISH',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.accentYellow.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppTheme.accentYellow,
                        ),
                      ),
                      child: Text(
                        '✓ Confidence: $confidencePercent%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
