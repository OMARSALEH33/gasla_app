import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../theme/app_colors.dart';
import '../../models/saved_address.dart';
import '../../services/address_store.dart';
import '../../services/location_service.dart';
import 'map_picker_screen.dart';

/// الـ Bottom Sheet يلي فيها كل تدفق إضافة عنوان جديد:
/// زر "استخدم موقعي الحالي" → GPS → reverse geocoding → حقول قابلة للتعديل → حفظ
/// أو (لو رفض الصلاحية) → فتح الخريطة يدويًا متل Talabat
class AddressPickerSheet extends StatefulWidget {
  const AddressPickerSheet({super.key});

  /// دالة مساعدة لفتح الشيت من أي مكان بالتطبيق
  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddressPickerSheet(),
    );
  }

  @override
  State<AddressPickerSheet> createState() => _AddressPickerSheetState();
}

class _AddressPickerSheetState extends State<AddressPickerSheet> {
  final _countryController = TextEditingController();
  final _cityController = TextEditingController();
  final _areaController = TextEditingController();
  final _streetController = TextEditingController();
  final _customLabelController = TextEditingController();

  double? _latitude;
  double? _longitude;
  bool _isLoadingLocation = false;
  bool _hasLocation = false;
  String _selectedLabel = 'المنزل'; // المنزل / العمل / أخرى

  @override
  void dispose() {
    _countryController.dispose();
    _cityController.dispose();
    _areaController.dispose();
    _streetController.dispose();
    _customLabelController.dispose();
    super.dispose();
  }

  void _fillFields(LocationResult result) {
    setState(() {
      _latitude = result.latitude;
      _longitude = result.longitude;
      _countryController.text = result.country;
      _cityController.text = result.city;
      _areaController.text = result.area;
      _streetController.text = result.streetDetails;
      _hasLocation = true;
    });
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _isLoadingLocation = true);
    try {
      final result = await LocationService.getCurrentLocation();
      _fillFields(result);
    } on LocationPermissionDeniedException {
      // رفض الصلاحية → افتح الخريطة يدويًا
      if (!mounted) return;
      final result = await Navigator.of(context).push<LocationResult>(
        MaterialPageRoute(builder: (_) => const MapPickerScreen()),
      );
      if (result != null) _fillFields(result);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('صار في مشكلة بتحديد الموقع، جرب من الخريطة يدويًا')),
      );
    } finally {
      if (mounted) setState(() => _isLoadingLocation = false);
    }
  }

  Future<void> _openMapManually() async {
    final result = await Navigator.of(context).push<LocationResult>(
      MaterialPageRoute(builder: (_) => const MapPickerScreen()),
    );
    if (result != null) _fillFields(result);
  }

  void _saveAddress() {
    final label = _selectedLabel == 'أخرى' && _customLabelController.text.trim().isNotEmpty
        ? _customLabelController.text.trim()
        : _selectedLabel;

    final icon = switch (_selectedLabel) {
      'المنزل' => Icons.home_outlined,
      'العمل' => Icons.work_outline,
      _ => Icons.location_on_outlined,
    };

    AddressStore.instance.addAddress(
      SavedAddress(
        id: const Uuid().v4(),
        label: label,
        icon: icon,
        country: _countryController.text.trim(),
        city: _cityController.text.trim(),
        area: _areaController.text.trim(),
        streetDetails: _streetController.text.trim(),
        latitude: _latitude ?? 0,
        longitude: _longitude ?? 0,
      ),
    );

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ العنوان بنجاح')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'إضافة عنوان جديد',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 18),

              // زر استخدام الموقع الحالي
              SizedBox(
                height: 54,
                child: OutlinedButton.icon(
                  onPressed: _isLoadingLocation ? null : _useCurrentLocation,
                  icon: _isLoadingLocation
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                        )
                      : const Text('📍', style: TextStyle(fontSize: 16)),
                  label: const Text('Use Current Location'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.primary),
                    foregroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: TextButton(
                  onPressed: _openMapManually,
                  child: const Text('أو اختر الموقع من الخريطة يدويًا',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ),
              ),

              if (_hasLocation) ...[
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 8),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('عدّل العنوان إذا حبيت', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 10),
                _field('الدولة', _countryController),
                const SizedBox(height: 10),
                _field('المدينة', _cityController),
                const SizedBox(height: 10),
                _field('المنطقة / الحي', _areaController),
                const SizedBox(height: 10),
                _field('الشارع / تفاصيل إضافية', _streetController),

                const SizedBox(height: 18),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('احفظه باسم', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _labelChip('المنزل', Icons.home_outlined),
                    const SizedBox(width: 8),
                    _labelChip('العمل', Icons.work_outline),
                    const SizedBox(width: 8),
                    _labelChip('أخرى', Icons.location_on_outlined),
                  ],
                ),
                if (_selectedLabel == 'أخرى') ...[
                  const SizedBox(height: 10),
                  _field('اسم العنوان (مثلاً: بيت أهلي)', _customLabelController),
                ],

                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _saveAddress,
                  child: const Text('Save Address'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  Widget _labelChip(String label, IconData icon) {
    final bool isSelected = _selectedLabel == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedLabel = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryLight : AppColors.surfaceGrey,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent),
          ),
          child: Column(
            children: [
              Icon(icon, size: 18, color: isSelected ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
