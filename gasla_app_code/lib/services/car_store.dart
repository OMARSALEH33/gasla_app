import 'package:flutter/material.dart';

// نموذج بيانات السيارة
class CarModel {
  final String id;
  final String title;
  final String plateNumber;
  final String color;

  CarModel({
    required this.id,
    required this.title,
    required this.plateNumber,
    required this.color,
  });
}

// المتجر المركزي لإدارة السيارات في كل التطبيق
class CarStore extends ChangeNotifier {
  CarStore._();
  static final CarStore instance = CarStore._();

  final List<CarModel> _cars = []; // تبدأ فارغة تماماً بدون مازدا

  List<CarModel> get cars => List.unmodifiable(_cars);

  // إضافة سيارة جديدة (بدون حد أقصى)
  void addCar(CarModel car) {
    _cars.add(car);
    notifyListeners(); // يحدّث شاشة الحجز وشاشة سياراتي فوراً
  }

  // حذف سيارة
  void removeCar(String id) {
    _cars.removeWhere((car) => car.id == id);
    notifyListeners();
  }
}