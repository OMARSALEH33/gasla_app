import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../services/location_service.dart';

/// ==========================================================
/// ⚠️ نسخة Frontend فقط - خريطة "وهمية" (Mock) بدون Google Maps API
/// الشكل بس تصميم يحاكي خريطة (خطوط شبكة + دبوس بالنص)، بدون رسوم
/// ولا API Key. لما يصير عندك Backend وحساب Google Cloud فعّال:
///   1) رجّع google_maps_flutter لـ pubspec.yaml
///   2) استبدل الـ Container تبع الخلفية بـ GoogleMap widget حقيقي
///   3) استبدل _mockCoordinates بإحداثيات حقيقية من onCameraMove
/// ==========================================================
class MapPickerScreen extends StatefulWidget {
  const MapPickerScreen({super.key});

  @override
  State<MapPickerScreen> createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  bool _isLoadingAddress = false;
  final String _previewAddress = 'الأردن، عمّان، خلدا، شارع 12';

  Future<void> _confirmLocation() async {
    setState(() => _isLoadingAddress = true);
    // TODO: بدّل هاد بإحداثيات حقيقية من مركز الخريطة الفعلية
    final result = await LocationService.reverseGeocode(31.9539, 35.9106);
    if (!mounted) return;
    Navigator.of(context).pop<LocationResult>(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // خلفية الخريطة الوهمية (شكل شبكة يحاكي خريطة بدون أي API)
          Container(
            color: const Color(0xFFE9EEF3),
            child: CustomPaint(
              size: Size.infinite,
              painter: _FakeMapGridPainter(),
            ),
          ),

          // الدبوس الثابت بنص الشاشة
          const IgnorePointer(
            child: Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 40),
                child: Icon(Icons.location_on, size: 46, color: AppColors.primary),
              ),
            ),
          ),

          // زر رجوع
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.topRight,
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textPrimary),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
              ),
            ),
          ),

          // ملاحظة توضيحية إنه هاي خريطة تجريبية
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: const EdgeInsets.only(top: 16),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'خريطة تجريبية (Frontend Demo)',
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
          ),

          // كرت العنوان + زر التأكيد بالأسفل
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SafeArea(
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 16, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        if (_isLoadingAddress)
                          const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                          )
                        else
                          const Icon(Icons.location_on, color: AppColors.primary, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _previewAddress,
                            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _isLoadingAddress ? null : _confirmLocation,
                      child: const Text('تأكيد هذا الموقع'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// يرسم شبكة خطوط بسيطة تحاكي شكل خريطة، بدون أي API أو مصاريف
class _FakeMapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.6)
      ..strokeWidth = 1;

    const gap = 32.0;
    for (double x = 0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
