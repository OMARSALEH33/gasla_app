import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// شاشة التقويم - حط هون تقويم الحجوزات
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'التقويم 📅\n(بنبنيها لاحقًا)',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      ),
    );
  }
}
