import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../main_shell.dart';
import 'create_account_screen.dart';

/// شاشة إدخال رمز التحقق (OTP) - 6 أرقام
/// هون بيصير الـ Passwordless Authentication:
/// - إذا الرقم مسجّل قبل → يدخل مباشرة عالتطبيق (MainShell)
/// - إذا الرقم جديد → ينتقل لشاشة إنشاء حساب (CreateAccountScreen)
class OtpScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpScreen({super.key, required this.phoneNumber});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 6;
  final List<TextEditingController> _controllers =
      List.generate(_otpLength, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(_otpLength, (_) => FocusNode());

  bool _isLoading = false;

  // TODO: استبدل هاد بمنطق حقيقي - نداء API يتحقق هل الرقم مسجل بقاعدة البيانات أو لأ
  // حاليًا: أي رقم ينتهي برقم زوجي = "مستخدم موجود"حاليا بدون باك اند لما يصير عندي باك اند حقيقي بدك اتغير الفنكشن وبنتنادي apis حقيقي  (بس للتجربة المحلية)
  bool _mockUserExists(String phone) {
    final lastDigit = phone[phone.length - 1];
    return int.tryParse(lastDigit) != null && int.parse(lastDigit) % 2 == 0;
  }

  String get _otpCode => _controllers.map((c) => c.text).join();
  bool get _isComplete => _otpCode.length == _otpLength;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onDigitChanged(int index, String value) {
    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
    setState(() {});
    if (_isComplete) _verifyOtp();
  }

  Future<void> _verifyOtp() async {
    setState(() => _isLoading = true);

    // TODO: هون بترسل _otpCode + widget.phoneNumber لـ API التحقق الحقيقي
    await Future.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;
    setState(() => _isLoading = false);

    final bool userExists = _mockUserExists(widget.phoneNumber);

    if (userExists) {
      // المستخدم موجود → دخول مباشر
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainShell()),
        (route) => false,
      );
    } else {
      // مستخدم جديد → إنشاء حساب
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => CreateAccountScreen(phoneNumber: widget.phoneNumber),
        ),
      );
    }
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
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Enter verification code',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 8),
              Text(
                'Sent to ${widget.phoneNumber}',
                style: const TextStyle(fontSize: 14, color: AppColors.textSecondary),
                textDirection: TextDirection.ltr,
              ),
              const SizedBox(height: 32),

              Directionality(
                textDirection: TextDirection.ltr, // ترتيب خانات الـ OTP يكون دايمًا LTR
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_otpLength, (index) {
                    return SizedBox(
                      width: 46,
                      height: 56,
                      child: TextField(
                        controller: _controllers[index],
                        focusNode: _focusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                        decoration: InputDecoration(
                          counterText: '',
                          filled: true,
                          fillColor: AppColors.surfaceGrey,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(color: AppColors.primary, width: 2),
                          ),
                        ),
                        onChanged: (value) => _onDigitChanged(index, value),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 24),
              if (_isLoading)
                const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),

              const Spacer(),

              Center(
                child: TextButton(
                  onPressed: () {
                    // TODO: نداء API لإعادة إرسال الرمز
                  },
                  child: const Text(
                    'Resend code',
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                  ),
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
