import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import './auth/welcome_screen.dart'; // تأكد من صحة مسار ملف شاشة الـ Welcome لديك

// الكلاس الأساسي للشاشة ليتم استدعاؤه بـ const LogoutScreen()
class LogoutScreen extends StatelessWidget {
  const LogoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: const Text(
        'تسجيل الخروج',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),
      content: const Text(
        'هل أنت تأكد من أنك تريد تسجيل الخروج من التطبيق؟',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: AppColors.textSecondary,
        ),
      ),
      actionsAlignment: MainAxisAlignment.spaceEvenly,
      actions: [
        // زر الإلغاء
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text(
            'إلغاء',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        // زر التأكيد
        ElevatedButton(
          onPressed: () {
            // الانتقال لشاشة الـ Welcome وتصفير كافة الشاشات السابقة
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => const WelcomeScreen(),
              ),
              (route) => false,
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            elevation: 0,
          ),
          child: const Text(
            'تسجيل الخروج',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

// دالة مساعدة اختيارية في حال أردت استدعاء النافذة كـ Dialog مستقبلاً
void showLogoutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) => const LogoutScreen(),
  );
}