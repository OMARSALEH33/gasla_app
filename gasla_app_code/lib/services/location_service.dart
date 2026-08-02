/// ==========================================================
/// ⚠️ نسخة Frontend فقط - كل شي هون Mock (بيانات وهمية)
/// لما يصير عندك Backend ومستعد تدفع على Google Maps API:
///  1) رجّع geolocator + geocoding + google_maps_flutter لـ pubspec.yaml
///  2) بدّل كل TODO تحت بنداء حقيقي لـ Geolocator / placemarkFromCoordinates
/// ==========================================================
library;

/// نتيجة موحّدة لأي عملية تحديد موقع (سواء من GPS أو من الخريطة اليدوية)
class LocationResult {
  final double latitude;
  final double longitude;
  final String country;
  final String city;
  final String area;
  final String streetDetails;

  const LocationResult({
    required this.latitude,
    required this.longitude,
    required this.country,
    required this.city,
    required this.area,
    required this.streetDetails,
  });
}

/// استثناء مخصص لما يرفض المستخدم صلاحية الموقع
/// (بنستخدمه بالواجهة عشان نفتح شاشة الخريطة اليدوية بدله)
class LocationPermissionDeniedException implements Exception {}

class LocationService {
  /// TODO: بدّل هاد بنداء GPS حقيقي (Geolocator.getCurrentPosition)
  /// حاليًا: بيرجع عنوان وهمي ثابت بعد نص ثانية (يحاكي شكل التحميل الحقيقي)
  static Future<LocationResult> getCurrentLocation() async {
    await Future.delayed(const Duration(milliseconds: 900));

    // بيانات وهمية - مطابقة للمثال يلي انطلب: الأردن، عمّان، خلدا، شارع 12
    return const LocationResult(
      latitude: 31.9539,
      longitude: 35.9106,
      country: 'الأردن',
      city: 'عمّان',
      area: 'خلدا',
      streetDetails: 'شارع 12',
    );

    // لو حبيت تجرب سيناريو "رفض الصلاحية" شغّل هاد السطر بدل الـ return فوق:
    // throw LocationPermissionDeniedException();
  }

  /// TODO: بدّل هاد بنداء reverse geocoding حقيقي (placemarkFromCoordinates)
  /// حاليًا: بيرجع نفس العنوان الوهمي دايمًا (تستخدمه شاشة الخريطة اليدوية)
  static Future<LocationResult> reverseGeocode(double lat, double lng) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return LocationResult(
      latitude: lat,
      longitude: lng,
      country: 'الأردن',
      city: 'عمّان',
      area: 'خلدا',
      streetDetails: 'شارع 12',
    );
  }
}
