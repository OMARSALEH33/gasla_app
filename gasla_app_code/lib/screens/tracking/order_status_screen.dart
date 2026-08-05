import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../tracking/live_tracking_screen.dart';

/// كل حالات الحجز الممكنة
enum BookingStatus {
  pending, // تم استلام الطلب
  accepted, // تم قبول الطلب
  captainOnTheWay, // الكابتن بالطريق
  started, // بدأ الغسيل
  completed, // تم الانتهاء
  cancelled, // ملغي (حالة نهائية بديلة)
  refunded, // مسترجع (حالة نهائية بديلة)
}

/// شاشة "حالة الحجز" - بتعرض Stepper بالخطوات الأساسية
/// (Pending → Accepted → Captain On The Way → Started → Completed)
/// ولو كانت الحالة Cancelled أو Refunded بتعرض بانر خاص بدل الـ Stepper
class OrderStatusScreen extends StatelessWidget {
  final BookingStatus currentStatus;

  const OrderStatusScreen({
    super.key,
    this.currentStatus = BookingStatus.captainOnTheWay, // TODO: مرر الحالة الحقيقية من الـ API
  });

  // ترتيب الخطوات الأساسية (بدون الحالتين الاستثنائيتين)
  static const List<BookingStatus> _mainSteps = [
    BookingStatus.pending,
    BookingStatus.accepted,
    BookingStatus.captainOnTheWay,
    BookingStatus.started,
    BookingStatus.completed,
  ];

  static const Map<BookingStatus, String> _titles = {
    BookingStatus.pending: 'تم استلام الطلب',
    BookingStatus.accepted: 'تم قبول الطلب',
    BookingStatus.captainOnTheWay: 'الكابتن بالطريق',
    BookingStatus.started: 'بدأ الغسيل',
    BookingStatus.completed: 'تم الانتهاء',
    BookingStatus.cancelled: 'تم إلغاء الحجز',
    BookingStatus.refunded: 'تم استرجاع المبلغ',
  };

  static const Map<BookingStatus, IconData> _icons = {
    BookingStatus.pending: Icons.hourglass_empty,
    BookingStatus.accepted: Icons.check,
    BookingStatus.captainOnTheWay: Icons.directions_car,
    BookingStatus.started: Icons.water_drop_outlined,
    BookingStatus.completed: Icons.flag_outlined,
  };

  bool get _isTerminalAlternate =>
      currentStatus == BookingStatus.cancelled || currentStatus == BookingStatus.refunded;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حالة الحجز')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (_isTerminalAlternate)
              _buildAlternateStatusBanner()
            else
              _buildStepperCard(),

            const SizedBox(height: 20),
            const Text('حالات إضافية ممكنة', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _legendBadge('ملغي', AppColors.danger),
                _legendBadge('مسترجع', const Color(0xFF6B4FBB)),
              ],
            ),

            if (!_isTerminalAlternate &&
                (currentStatus == BookingStatus.captainOnTheWay || currentStatus == BookingStatus.started)) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
              onPressed: () { Navigator.of(context).push(
               MaterialPageRoute(builder: (_) => const LiveTrackingScreen()),
              );
                },
                icon: const Icon(Icons.location_on_outlined),
                label: const Text('تتبع الكابتن مباشرة'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStepperCard() {
    final currentIndex = _mainSteps.indexOf(currentStatus);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surfaceGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: List.generate(_mainSteps.length, (index) {
          final step = _mainSteps[index];
          final bool isDone = index < currentIndex;
          final bool isCurrent = index == currentIndex;
          final bool isLast = index == _mainSteps.length - 1;

          return Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StepDot(icon: _icons[step]!, isDone: isDone, isCurrent: isCurrent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _titles[step]!,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w600,
                              color: isDone || isCurrent ? AppColors.textPrimary : AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              if (!isLast)
                Padding(
                  padding: const EdgeInsets.only(right: 13),
                  child: Container(
                    width: 2,
                    height: 22,
                    color: isDone ? AppColors.primary : AppColors.border,
                  ),
                ),
              const SizedBox(height: 6),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildAlternateStatusBanner() {
    final bool isCancelled = currentStatus == BookingStatus.cancelled;
    final Color color = isCancelled ? AppColors.danger : const Color(0xFF6B4FBB);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(isCancelled ? Icons.cancel_outlined : Icons.replay_outlined, size: 40, color: color),
          const SizedBox(height: 12),
          Text(
            _titles[currentStatus]!,
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: color),
          ),
        ],
      ),
    );
  }

  Widget _legendBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: color),
      ),
    );
  }
}

/// دائرة الخطوة بالـ Stepper (فارغة / مكتملة / حالية)
class _StepDot extends StatelessWidget {
  final IconData icon;
  final bool isDone;
  final bool isCurrent;

  const _StepDot({required this.icon, required this.isDone, required this.isCurrent});

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color fg = AppColors.textSecondary;

    if (isDone) {
      bg = AppColors.primary;
      fg = Colors.white;
    } else if (isCurrent) {
      bg = AppColors.navyDark;
      fg = Colors.white;
    }

    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(isDone ? Icons.check : icon, size: 14, color: fg),
    );
  }
}