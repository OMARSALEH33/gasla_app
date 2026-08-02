import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class _Transaction {
  final String title;
  final String date;
  final double amount; // موجب = إضافة رصيد، سالب = خصم
  const _Transaction(this.title, this.date, this.amount);
}

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  static const List<_Transaction> _transactions = [
    _Transaction('غسيل سيارة - تويوتا كامري', '2 أغسطس 2026', -45),
    _Transaction('غسيل سيارة - هيونداي سوناتا', '30 يوليو 2026', 200),
    _Transaction('شحن رصيد', '28 يوليو 2026', -60),
    _Transaction('شحن رصيد', '20 يوليو 2026', 150),
    _Transaction('غسيل سيارة - نيسان التيما', '15 يوليو 2026', -45),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('محفظتي')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        children: [
          // كرت الرصيد
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 28),
            decoration: BoxDecoration(
              color: AppColors.cardMint,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Text('الرصيد المتاح', style: TextStyle(color: AppColors.textSecondary)),
                SizedBox(height: 6),
                Text(
                  '200.00 ر.س',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                ),
                SizedBox(height: 4),
                Text(
                  'أخر تحديث: اليوم 3:45 م',
                  style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  child: const Text('شحن الرصيد +'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                    side: const BorderSide(color: AppColors.primary),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('تحويل ⇄', style: TextStyle(color: AppColors.primary)),
                ),
              ),
            ],
          ),

          const SizedBox(height: 26),
          const Text('آخر المعاملات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),

          ..._transactions.map((t) => _transactionTile(t)),
        ],
      ),
    );
  }

  Widget _transactionTile(_Transaction t) {
    final bool isPositive = t.amount > 0;
    final Color color = isPositive ? AppColors.success : AppColors.danger;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Text(
              '${isPositive ? '+' : ''}${t.amount.toStringAsFixed(0)} ر.س',
              style: TextStyle(fontWeight: FontWeight.w800, color: color),
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 3),
                Text(t.date, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isPositive ? Icons.add : Icons.local_car_wash_outlined,
                size: 16,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
