import 'package:flutter/material.dart';
import 'package:sign_language_recognition/screens/detect_screen.dart';
import 'package:sign_language_recognition/theme/app_theme.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.primaryPurple,
              AppTheme.secondaryPurple,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  // Header
                  Text(
                    '🤟',
                    style: Theme.of(context).textTheme.displayLarge!.copyWith(
                          fontSize: 80,
                        ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Sign Language Recognition',
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Using MediaPipe • English & Tamil',
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),

                  // Features List
                  _buildFeatureCard(
                    icon: '📷',
                    title: 'Real-time Detection',
                    description:
                        'Live gesture recognition using your device camera',
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureCard(
                    icon: '🎯',
                    title: 'High Accuracy',
                    description: 'Advanced ML models with 90%+ accuracy rate',
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureCard(
                    icon: '🗣️',
                    title: 'Voice Output',
                    description: 'Automatic text-to-speech in English & Tamil',
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureCard(
                    icon: '🌐',
                    title: 'Bilingual Support',
                    description: 'Complete Tamil & English translations',
                  ),
                  const SizedBox(height: 60),

                  // Start Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const DetectScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                        elevation: 8,
                      ),
                      child: Text(
                        'Start Recognition',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureCard({
    required String icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 32)),
          const SizedBox(height: 12),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: Colors.white70,
                  fontSize: 13,
                ),
          ),
        ],
      ),
    );
  }
}
