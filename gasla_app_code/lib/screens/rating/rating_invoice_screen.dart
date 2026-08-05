import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../main_shell.dart';

class RatingInvoiceScreen extends StatefulWidget {
  const RatingInvoiceScreen({super.key});

  @override
  State<RatingInvoiceScreen> createState() => _RatingInvoiceScreenState();
}

class _RatingInvoiceScreenState extends State<RatingInvoiceScreen> {
  int rating = 5;

  void _submitRating() {
    // TODO: هون بترسل التقييم + التعليق + الصورة لـ API الحقيقي لما يصير عندك Backend

    // 1) نعرض رسالة تأكيد للمستخدم إنه التقييم انبعت
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 10),
            Text('تم إرسال التقييم بنجاح'),
          ],
        ),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );

    // 2) بعد لحظة بسيطة (عشان يشوف المستخدم رسالة التأكيد) نرجعه صراحة لـ MainShell
    //    (بدل الاعتماد على route.isFirst يلي ممكن تختلف حسب طريقة التنقل)
    Future.delayed(const Duration(milliseconds: 900), () {
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const MainShell()),
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('تم الانتهاء من الغسيل', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CircleAvatar(radius: 40, backgroundColor: AppColors.primaryLight, child: Icon(Icons.check, size: 40, color: AppColors.primary)),
              const SizedBox(height: 12),
              const Text('تم الانتهاء من غسيل سيارتك بنجاح ✨', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              const Text('تقييم الكابتن (أحمد علي)', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    icon: Icon(index < rating ? Icons.star : Icons.star_border, color: Colors.amber, size: 32),
                    onPressed: () => setState(() => rating = index + 1),
                  );
                }),
              ),
              const SizedBox(height: 16),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'أضف تعليق (اختياري)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.camera_alt, color: AppColors.primary),
                label: const Text('أضف صورة لسيارتك (اختياري)', style: TextStyle(color: AppColors.primary)),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _submitRating,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  child: const Text('إرسال التقييم', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.picture_as_pdf, color: AppColors.danger),
                label: const Text('تحميل الفاتورة PDF', style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}