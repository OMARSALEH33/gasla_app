import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; 
import 'theme/app_theme.dart';
import 'screens/auth/welcome_screen.dart';
import 'package:firebase_core/firebase_core.dart'; // 



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? initError;

  try {
    await Firebase.initializeApp();
  } catch (e) {
    initError = e.toString();
  }

  runApp(
    initError != null
        ? MaterialApp(
            home: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    'حدث خطأ أثناء تهيئة التطبيق:\n$initError',
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                )
              ),
            ),
          )
        : const GaslaApp(),
  );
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
