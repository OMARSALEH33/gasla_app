import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// الشاشة الرئيسية - حط هون محتوى الصفحة الرئيسية متل الخدمات، السيارات، إلخ
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'الرئيسية 🏠\n(بنبنيها لاحقًا)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
