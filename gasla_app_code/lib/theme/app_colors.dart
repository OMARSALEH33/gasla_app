import 'package:flutter/material.dart';

/// ألوان التطبيق - مأخوذة من تصميم الشاشات المرفقة
/// نظام الألوان الأساسي: تركواز/أخضر مائي كلون رئيسي، وكحلي غامق للبار السفلي
class AppColors {
  AppColors._();

  // اللون الرئيسي (الأزرار، الأيقونات النشطة، النصوص المميزة)
  static const Color primary = Color(0xFF2CBFA8);
  static const Color primaryDark = Color(0xFF1FA090);
  static const Color primaryLight = Color(0xFFE3F6F2); // خلفية فاتحة مائلة للتركواز

  // الكحلي الغامق (البار السفلي، بعض النصوص القوية)
  static const Color navyDark = Color(0xFF0E1B2C);
  static const Color navyDarkAlt = Color(0xFF13273D);

  // خلفيات
  static const Color background = Color(0xFFFFFFFF);
  static const Color surfaceGrey = Color(0xFFF3F4F6); // خلفية التبويبات (الهدايا المستلمة/المرسلة)
  static const Color cardMint = Color(0xFFEAF7F4); // خلفية كرت المحفظة

  // نصوص
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF8A8FA3);
  static const Color textOnDark = Color(0xFFFFFFFF);

  // ألوان دلالية (المعاملات المالية)
  static const Color success = Color(0xFF27AE60); // شحن رصيد / مبلغ داخل
  static const Color danger = Color(0xFFE74C3C); // خصم / مبلغ خارج
  static const Color warning = Color(0xFFF5A623); // قيد الانتظار
  static const Color star = Color(0xFFFFC107); // نجوم التقييم

  // حدود وفواصل
  static const Color border = Color(0xFFE7E9EE);
  static const Color divider = Color(0xFFEFF1F5);
}
