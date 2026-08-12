import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../tracking/order_status_screen.dart';
import '../../services/boking_store.dart';
import '../../services/invoice_store.dart'; // <--- استيراد مخزن الفواتير

class BookingSummaryScreen extends StatelessWidget {
  const BookingSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final booking = BookingStore.instance;

    // 1. تجميع اسم الخدمة والخدمات الإضافية (مثال: غسيل خارجي + معطر)
    String serviceDisplay = booking.serviceType.isNotEmpty ? booking.serviceType : 'غسيل خارجي';
    if (booking.extraServices.isNotEmpty) {
      serviceDisplay += ' + ${booking.extraServices.join(' + ')}';
    }

    // 2. تجميع التاريخ والوقت
    String dateTimeDisplay = (booking.selectedDate.isNotEmpty || booking.selectedTime.isNotEmpty)
        ? '${booking.selectedDate} - ${booking.selectedTime}'
        : '3 آب 2026 - 10:00 ص';

    // 3. قراءة بيانات السيارة
    String carDisplay = booking.selectedCar != null
        ? '${booking.selectedCar!.title} (${booking.selectedCar!.plateNumber})'
        : 'غير محدد';

    // 4. قراءة بيانات الموقع
    String locationDisplay = booking.selectedAddress != null
        ? (booking.selectedAddress!.fullAddress.isNotEmpty
            ? booking.selectedAddress!.fullAddress
            : booking.selectedAddress!.label)
        : 'غير محدد';

    // 5. طريقة الدفع والسعر الإجمالي
    String paymentDisplay = booking.paymentMethod.isNotEmpty ? booking.paymentMethod : 'Visa';
    String totalDisplay = '${booking.totalPrice.toStringAsFixed(2)} د.أ';

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'ملخص الحجز',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _SummaryRow(label: 'نوع الخدمة', value: serviceDisplay),
                  _SummaryRow(label: 'الموعد', value: dateTimeDisplay),
                  _SummaryRow(label: 'السيارة', value: carDisplay),
                  _SummaryRow(label: 'الموقع', value: locationDisplay),
                  _SummaryRow(label: 'طريقة الدفع', value: paymentDisplay),
                  const Divider(),
                  _SummaryRow(label: 'الإجمالي', value: totalDisplay, isTotal: true),
                ],
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // 1. إضافة الفاتورة الجديدة لمخزن الفواتير تلقائياً
                  InvoiceStore.instance.addInvoice(
                    serviceName: serviceDisplay,
                    carName: carDisplay,
                    date: dateTimeDisplay,
                    paymentMethod: paymentDisplay,
                    amount: totalDisplay,
                  );

                  // 2. الانتقال لشاشة تتبع الطلب وتصفير مسار الرجوع
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OrderStatusScreen(),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'تأكيد الحجز',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isTotal;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                fontSize: isTotal ? 16 : 14,
                color: isTotal ? AppColors.primary : AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}