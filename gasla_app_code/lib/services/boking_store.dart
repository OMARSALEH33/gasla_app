import 'package:flutter/material.dart';
import '../models/saved_address.dart';
import '../services/car_store.dart'; // أو المسار الذي يحتوي على CarModel

class BookingStore extends ChangeNotifier {
  static final BookingStore instance = BookingStore._internal();
  BookingStore._internal();

  // 1. نوع الخدمة الأساسية والسعر
  String serviceType = 'غسيل خارجي';
  double servicePrice = 0.0;

  // 2. الموعد والتاريخ
  String selectedDate = '';
  String selectedTime = '';

  // 3. السيارة والموقع
  CarModel? selectedCar;
  SavedAddress? selectedAddress;

  // 4. الخدمات الإضافية وطريقة الدفع
  List<String> extraServices = [];
  double extrasTotal = 0.0;
  String paymentMethod = 'Visa';

  // --- دوال التحديث ---

  void setService(String type, double price) {
    serviceType = type;
    servicePrice = price;
    notifyListeners();
  }

  void setDateTime(String date, String time) {
    selectedDate = date;
    selectedTime = time;
    notifyListeners();
  }

  void setSelectedCar(CarModel? car) {
    selectedCar = car;
    notifyListeners();
  }

  void setSelectedAddress(SavedAddress? address) {
    selectedAddress = address;
    notifyListeners();
  }

  void setExtras(List<String> extras, double total) {
    extraServices = extras;
    extrasTotal = total;
    notifyListeners();
  }

  void setPaymentMethod(String method) {
    paymentMethod = method;
    notifyListeners();
  }

  double get totalPrice => servicePrice + extrasTotal;
}