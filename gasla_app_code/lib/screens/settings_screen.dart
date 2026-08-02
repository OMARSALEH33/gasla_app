import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool marketing = true;
  bool whatsapp = true;
  bool sms = true;
  bool email = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        children: [
          _navTile(Icons.language_outlined, 'تغير اللغة'),
          _navTile(Icons.shield_outlined, 'سياسة الخصوصية'),
          _navTile(Icons.warning_amber_outlined, 'الشروط والأحكام'),

          const SizedBox(height: 22),
          const Text(
            'للقي الإشعارات',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _switchTile(Icons.campaign_outlined, 'الإشعارات التسويقية', marketing,
              (v) => setState(() => marketing = v)),
          _switchTile(Icons.phone_in_talk_outlined, 'رسائل الواتس آب', whatsapp,
              (v) => setState(() => whatsapp = v)),
          _switchTile(Icons.sms_outlined, 'الرسائل النصية', sms,
              (v) => setState(() => sms = v)),
          _switchTile(Icons.email_outlined, 'رسائل البريد الإلكتروني', email,
              (v) => setState(() => email = v)),
        ],
      ),
    );
  }

  Widget _navTile(IconData icon, String title) {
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
    );
  }

  Widget _switchTile(IconData icon, String title, bool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.surfaceGrey,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: AppColors.primary,
            ),
            const Spacer(),
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 16, color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
