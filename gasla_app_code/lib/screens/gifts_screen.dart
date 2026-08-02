import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GiftsScreen extends StatefulWidget {
  const GiftsScreen({super.key});

  @override
  State<GiftsScreen> createState() => _GiftsScreenState();
}

class _GiftsScreenState extends State<GiftsScreen> {
  // true = تبويب "الهدايا المرسلة" هو النشط (مطابق للصورة)
  bool _showSent = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            const Text(
              'الهدايا',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'عبّر عن شعورك واهديهم غسلة ',
                  style: TextStyle(fontSize: 15, color: AppColors.textPrimary),
                ),
                Text('💛', style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 22),

            // زر اختر الهدية
            SizedBox(
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Text('🎁', style: TextStyle(fontSize: 18)),
                label: const Text('اختر الهدية'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),

            // تبويبات: الهدايا المستلمة / الهدايا المرسلة
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(child: _buildTab('الهدايا المستلمة', !_showSent)),
                  Expanded(child: _buildTab('الهدايا الفرسلة', _showSent)),
                ],
              ),
            ),
            const SizedBox(height: 60),

            // الحالة الفارغة
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: AppColors.navyDark,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Center(
                child: Text('🎀', style: TextStyle(fontSize: 30)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _showSent ? 'ما أرسلت هدايا للحين' : 'ما استلمت هدايا للحين',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, bool isActive) {
    return GestureDetector(
      onTap: () => setState(() => _showSent = title == 'الهدايا الفرسلة'),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
            color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
