import 'package:flutter/material.dart';
import '../models/saved_address.dart';

/// مخزن مؤقت بالذاكرة لكل المواقع المحفوظة (البيت، الشغل، إلخ)
/// TODO: لما يصير عندك Backend، بدّل هاد الكلاس بنداءات API حقيقية
/// (GET /addresses, POST /addresses, DELETE /addresses/:id) واحتفظ بنفس
/// الـ interface (addAddress / removeAddress / addresses) عشان باقي
/// التطبيق ما يحتاج يتغيّر.
class AddressStore extends ChangeNotifier {
  AddressStore._internal();
  static final AddressStore instance = AddressStore._internal();

  final List<SavedAddress> _addresses = [];

  List<SavedAddress> get addresses => List.unmodifiable(_addresses);

  void addAddress(SavedAddress address) {
    _addresses.add(address);
    notifyListeners();
  }

  void removeAddress(String id) {
    _addresses.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  void updateAddress(SavedAddress updated) {
    final index = _addresses.indexWhere((a) => a.id == updated.id);
    if (index != -1) {
      _addresses[index] = updated;
      notifyListeners();
    }
  }
}
