import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const List<String> _faqs = [
    'كيف أحجز غسيل سيارة؟',
    'كيف أشحن رصيد المحفظة؟',
    'هل يمكنني إلغاء الحجز؟',
    'كيف أضيف سيارة جديدة؟',
    'ما هي طرق الدفع المتاحة؟',
  ];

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
      appBar: AppBar(title: const Text('مساعدة')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        children: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.chat_bubble_outline, color: Colors.green, size: 18),
                  label: const Text('واتساب'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.mail_outline, size: 18),
                  label: const Text('البريد'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          const Text('الأسئلة الشائعة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ..._faqs.map((q) => _faqTile(q)),
        ],
      ),
    );
  }

  Widget _faqTile(String question) {
    return Theme(
      data: ThemeData(dividerColor: Colors.transparent),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: AppColors.surfaceGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: ExpansionTile(
          title: Text(question, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.textSecondary,
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          children: const [
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'راح تلاقي هون تفاصيل الإجابة كاملة.',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
