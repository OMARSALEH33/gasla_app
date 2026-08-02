import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import 'home_screen.dart';
import 'calendar_screen.dart';
import 'gifts_screen.dart';
import 'account_screen.dart';

/// الحاوية الرئيسية للتطبيق - تدير التبويبات الأربعة الأساسية
/// ملاحظة: ترتيب items بملف app_bottom_nav.dart هو [حسابي, الهدايا, التقويم, الرئيسية]
/// لأن التطبيق RTL فبتصير الرئيسية أول شي من جهة اليمين بصريًا
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 3; // نبدأ من الرئيسية

  final List<Widget> _screens = const [
    AccountScreen(),
    GiftsScreen(),
    CalendarScreen(),
    HomeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
