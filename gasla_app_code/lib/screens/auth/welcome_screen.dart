import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'login_screen.dart';

/// شاشة الترحيب - أول شي يشوفه المستخدم لما يفتح التطبيق
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            children: [
              const Spacer(),

              // الشعار
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(Icons.local_car_wash, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 28),

              // صورة توضيحية (استبدلها بصورة حقيقية لسيارة نظيفة/موظف يغسل سيارة)
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Icon(Icons.directions_car_filled_rounded, size: 90, color: AppColors.primary),
                  // TODO: بدّل هاد الـ Icon بصورة Asset حقيقية:
                  // Image.asset('assets/images/welcome_car.png', fit: BoxFit.cover)
                ),
              ),
              const SizedBox(height: 32),

              const Text(
                'Professional Mobile Car Wash\nat Your Doorstep',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Book a professional car wash in minutes.\nChoose your time, track your washer, and pay securely.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  child: const Text('Get Started'),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
