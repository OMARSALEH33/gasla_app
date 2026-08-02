import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../main_shell.dart';

/// تظهر فقط للمستخدم الجديد (بعد التحقق من OTP وما كان رقمه مسجّل قبل)
class CreateAccountScreen extends StatefulWidget {
  final String phoneNumber;
  const CreateAccountScreen({super.key, required this.phoneNumber});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool get _isValid => _nameController.text.trim().length >= 2;

  void _onFinish() {
    if (!_isValid) return;
    // TODO: هون بترسل بيانات المستخدم الجديد للـ API وتخزنه
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              const Text(
                'إنشاء حساب جديد',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                'رح نستخدم ${widget.phoneNumber} لحسابك',
                style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                textDirection: TextDirection.ltr,
              ),
              const SizedBox(height: 32),

              TextField(
                controller: _nameController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  labelText: 'الاسم الكامل',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isValid ? _onFinish : null,
                  style: ElevatedButton.styleFrom(
                    disabledBackgroundColor: AppColors.border,
                  ),
                  child: const Text('إنشاء الحساب'),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
