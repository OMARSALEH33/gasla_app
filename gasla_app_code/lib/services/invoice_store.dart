import 'package:flutter/material.dart';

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

class InvoiceStore extends ChangeNotifier {
  static final InvoiceStore instance = InvoiceStore._internal();
  InvoiceStore._internal();

  // قائمة الفواتير الأولية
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

  // دالة إضافة فاتورة جديدة فور الحجز
  void addInvoice({
    required String serviceName,
    required String carName,
    required String date,
    required String paymentMethod,
    required String amount,
  }) {
    final nextIndex = (invoices.length + 1).toString().padLeft(3, '0');
    final newInvoice = InvoiceModel(
      id: '#INV-2026-$nextIndex',
      date: date,
      serviceName: serviceName,
      carName: carName,
      amount: amount,
      paymentMethod: paymentMethod,
    );

    // إضافتها في البداية لتظهر في أول القائمة
    invoices.insert(0, newInvoice);
    notifyListeners();
  }
}