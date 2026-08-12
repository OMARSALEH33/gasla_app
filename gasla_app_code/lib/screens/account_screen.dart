import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'settings_screen.dart';
import 'wallet_screen.dart';
import 'help_screen.dart';
import 'my_car_screen.dart';
import 'invoices_screen.dart';
import '../screens/logout_screen.dart';
import '../services/user_store.dart';
import 'edit_profile_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: UserStore.instance,
        builder: (context, _) {
          final user = UserStore.instance;

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            children: [
              Row(
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                      );
                    },
                    child: const Text(
                      'تعديل',
                      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'حسابي',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // بطاقة الملف الشخصي
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        backgroundColor: AppColors.primaryLight,
                        child: Icon(Icons.person, size: 34, color: AppColors.primary),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user.name, // الاسم الديناميكي
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          5,
                          (i) => const Icon(Icons.star, size: 14, color: AppColors.star),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),

              _infoTile(Icons.mail_outline, user.email),
              const SizedBox(height: 10),
              _infoTile(Icons.phone_outlined, user.phone, ltr: true), // الرقم الديناميكي

              const SizedBox(height: 24),
              // تم حذف زر "الرؤية"
              _menuTile(Icons.account_balance_wallet_outlined, 'محفظة', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const WalletScreen()));
              }),
              _menuTile(Icons.directions_car_outlined, 'سياراتي', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const MyCarsScreen()));
              }),
              // تم حذف زر "أكواد الخصم"
              _menuTile(Icons.receipt_long_outlined, 'الفواتير', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const InvoicesScreen()));
              }), 
              _menuTile(Icons.settings_outlined, 'الإعدادات', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SettingsScreen()));
              }),
              _menuTile(Icons.help_outline, 'مساعدة', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const HelpScreen()));
              }),
              _menuTile(Icons.logout_outlined, 'تسجيل الخروج', () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const LogoutScreen()));
              }),
            ],
          );
        },
      ),
    );
  }

  Widget _infoTile(IconData icon, String text, {bool ltr = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.chevron_left, color: AppColors.textSecondary, size: 20),
          const Spacer(),
          Text(
            text,
            textDirection: ltr ? TextDirection.ltr : TextDirection.rtl,
            style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
          ),
          const SizedBox(width: 10),
          Icon(icon, size: 18, color: AppColors.textSecondary),
        ],
      ),
    );
  }

  Widget _menuTile(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.surfaceGrey,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const Icon(Icons.chevron_left, color: AppColors.textSecondary, size: 20),
              const Spacer(),
              Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}