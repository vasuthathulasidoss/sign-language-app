import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sign_language_recognition/providers/gesture_provider.dart';
import 'package:sign_language_recognition/providers/language_provider.dart';
import 'package:sign_language_recognition/screens/home_screen.dart';
import 'package:sign_language_recognition/theme/app_theme.dart';

void main() {
  runApp(const SignLanguageRecognitionApp());
}

class SignLanguageRecognitionApp extends StatelessWidget {
  const SignLanguageRecognitionApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => GestureProvider()),
      ],
      child: MaterialApp(
        title: 'Sign Language Recognition',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
