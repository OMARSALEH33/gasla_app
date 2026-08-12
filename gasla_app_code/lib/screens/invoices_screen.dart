import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'rating/rating_invoice_screen.dart'; // لشاشة تفاصيل الفاتورة/التقييم الموجودة لديك

class InvoiceModel {
  final String id;
  final String date;
  final String serviceName;
  final String carName;
  final String amount;
  final String paymentMethod;
  final bool isPaid;

  InvoiceModel({
    required this.id,
    required this.date,
    required this.serviceName,
    required this.carName,
    required this.amount,
    required this.paymentMethod,
    this.isPaid = true,
  });
}

class InvoicesScreen extends StatelessWidget {
  const InvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // قائمة الفواتير (يمكن جلبها مستقبلاً من API أو Database)
    final List<InvoiceModel> invoices = [
      InvoiceModel(
        id: '#INV-2026-001',
        date: '3 آب 2026 - 10:00 ص',
        serviceName: 'غسيل خارجي + معطر',
        carName: 'مازدا CX-9 (12-34567)',
        amount: '12.50 د.أ',
        paymentMethod: 'Visa',
      ),
      InvoiceModel(
        id: '#INV-2026-002',
        date: '25 تموز 2026 - 04:30 م',
        serviceName: 'غسيل شامل VIP',
        carName: 'تويوتا كامري (99-88765)',
        amount: '20.00 د.أ',
        paymentMethod: 'محفظة غسلة',
      ),
      InvoiceModel(
        id: '#INV-2026-003',
        date: '10 حزيران 2026 - 11:15 ص',
        serviceName: 'غسيل داخلي + تلميع',
        carName: 'مازدا CX-9 (12-34567)',
        amount: '15.00 د.أ',
        paymentMethod: 'كاش عند الخدمة',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'الفواتير',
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
      body: invoices.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'لا توجد فواتير سابقة',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: invoices.length,
              itemBuilder: (context, index) {
                final invoice = invoices[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGrey,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    onTap: () {
                      // الانتقال لشاشة تفاصيل الفاتورة عند الضغط عليها
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RatingInvoiceScreen(),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'مدفوعة',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Text(
                                invoice.id,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                invoice.amount,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    invoice.serviceName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    invoice.carName,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.payment,
                                    size: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    invoice.paymentMethod,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    invoice.date,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(
                                    Icons.access_time,
                                    size: 14,
                                    color: AppColors.textSecondary,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}