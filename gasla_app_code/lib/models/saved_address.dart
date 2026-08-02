import 'package:flutter/material.dart';

/// موديل يمثل موقع محفوظ (البيت، الشغل، أو أي عنوان تاني)
class SavedAddress {
  final String id;
  final String label; // مثال: المنزل / العمل / اسم مخصص
  final IconData icon;
  final String country;
  final String city;
  final String area; // الحي / المنطقة (مثلاً خلدا)
  final String streetDetails; // مثلاً "شارع 12"
  final double latitude;
  final double longitude;

  const SavedAddress({
    required this.id,
    required this.label,
    required this.icon,
    required this.country,
    required this.city,
    required this.area,
    required this.streetDetails,
    required this.latitude,
    required this.longitude,
  });

  /// العنوان كامل بسطر واحد للعرض
  String get fullAddress {
    final parts = [streetDetails, area, city, country].where((p) => p.trim().isNotEmpty);
    return parts.join('، ');
  }

  SavedAddress copyWith({
    String? label,
    IconData? icon,
    String? country,
    String? city,
    String? area,
    String? streetDetails,
    double? latitude,
    double? longitude,
  }) {
    return SavedAddress(
      id: id,
      label: label ?? this.label,
      icon: icon ?? this.icon,
      country: country ?? this.country,
      city: city ?? this.city,
      area: area ?? this.area,
      streetDetails: streetDetails ?? this.streetDetails,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
