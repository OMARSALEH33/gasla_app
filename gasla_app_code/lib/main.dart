import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; 
import 'theme/app_theme.dart';
import 'screens/auth/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart'; // 



void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Error initializing Firebase: $e');
  }
  runApp(const GaslaApp());
}

class GaslaApp extends StatelessWidget {
  const GaslaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'غسلة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // مهم جدًا: يخلي التطبيق كله RTL بشكل تلقائي
      // إعدادات اللغة والترجمة
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      // حذفنا الـ builder لتجنب فصل الـ Localizations
      // 👈 هنا بنحط شاشة الترحيب الحقيقية كأول شاشة تظهر
      home: const WelcomeScreen(),
    );
  }
}
