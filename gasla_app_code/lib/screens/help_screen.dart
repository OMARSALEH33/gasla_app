import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة الأسئلة والأجوبة
    final List<Map<String, String>> faqList = [
      {
        'question': 'كيف أحجز غسيل سيارة؟',
        'answer': 'يمكنك الحجز بسهولة من خلال الذهاب إلى الشاشة الرئيسية، ثم اختيار نوع الخدمة (داخلي/خارجي)، تحديد الموعد والسيارة والموقع، وأخيراً اضغط على تأكيد الحجز.',
      },
      {
        'question': 'كيف أشحن رصيد المحفظة؟',
        'answer': 'انتقل إلى صفحة "محفظة" من قائمة حسابي، اضغط على "شحن الرصيد"، اختر المبلغ وطريقة الدفع المناسبة ثم أتمم العملية.',
      },
      {
        'question': 'هل يمكنني إلغاء الحجز؟',
        'answer': 'نعم، يمكنك إلغاء الحجز من شاشة تتبع الطلبات قبل بدء مقدم الخدمة بالتوجه إلى موقعك.',
      },
      {
        'question': 'كيف أضيف سيارة جديدة؟',
        'answer': 'اذهب إلى قسم "سياراتي" من قائمة حسابي، واضغط على زر "إضافة سيارة جديدة"، أدخل نوع السيارة ورقم اللوحة ثم اضغط حفظ.',
      },
      {
        'question': 'ما هي طرق الدفع المتاحة؟',
        'answer': 'نوفر طرق دفع متعددة لتناسبك مثل البطاقات الائتمانية (Visa / MasterCard)، رصيد المحفظة في التطبيق، والدفع نقداً عند وصول الخدمة.',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'مساعدة',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          // أزرار التواصل (واتساب والبريد)
          Row(
            children: [
              Expanded(
                child: _buildContactButton(
                  icon: Icons.chat_bubble_outline,
                  label: 'واتساب',
                  onTap: () {
                    // كود فتح الواتساب
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildContactButton(
                  icon: Icons.mail_outline,
                  label: 'البريد',
                  onTap: () {
                    // كود إرسال إيميل
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // عنوان الأسئلة الشائعة
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              'الأسئلة الشائعة',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // قائمة الأسئلة القابلة للتوسع
          ...faqList.map((faq) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _buildFaqTile(
                  context,
                  question: faq['question']!,
                  answer: faq['answer']!,
                ),
              )),
        ],
      ),
    );
  }

  // ودجت السؤال القابل للتوسع عند الضغط عليه
  Widget _buildFaqTile(BuildContext context, {required String question, required String answer}) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
          iconColor: AppColors.textSecondary,
          collapsedIconColor: AppColors.textSecondary,
          title: Text(
            question,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                answer,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ودجت أزرار التواصل العلويّة
  Widget _buildContactButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, color: AppColors.primary, size: 20),
          ],
        ),
      ),
    );
  }
}