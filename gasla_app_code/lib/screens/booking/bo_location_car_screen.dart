import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/saved_address.dart';
import '../../services/address_store.dart';
import '../location/address_picker_sheet.dart';
import 'bo_payment_screen.dart';

class BookingLocationCarScreen extends StatefulWidget {
  const BookingLocationCarScreen({super.key});

  @override
  State<BookingLocationCarScreen> createState() => _BookingLocationCarScreenState();
}

class _BookingLocationCarScreenState extends State<BookingLocationCarScreen> {
  SavedAddress? selectedAddress;
  String selectedCar = 'مازدا CX-9';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('الموقع والسيارة', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            const Text('اختر الموقع المحفوظ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // قائمة المواقع الديناميكية المربوطة بـ AddressStore
            ListenableBuilder(
              listenable: AddressStore.instance,
              builder: (context, _) {
                final addresses = AddressStore.instance.addresses;

                if (addresses.isNotEmpty && selectedAddress == null) {
                  selectedAddress = addresses.first;
                }

                if (addresses.isEmpty) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'لا يوجد مواقع محفوظة حالياً، يمكنك إضافة موقع جديد بالأسفل',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return Column(
                  children: addresses.map((addr) {
                    final isSelected = selectedAddress?.id == addr.id;
                    return _buildOptionCard(
                      title: addr.label,
                      subtitle: addr.fullAddress.isEmpty ? 'بدون تفاصيل عنوان' : addr.fullAddress,
                      isSelected: isSelected,
                      onTap: () => setState(() => selectedAddress = addr),
                    );
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: () {
                AddressPickerSheet.show(context);
              },
              icon: const Icon(Icons.add_location_alt, color: AppColors.primary),
              label: const Text('إضافة موقع جديد', style: TextStyle(color: AppColors.primary)),
            ),

            const SizedBox(height: 24),

            const Text('اختر السيارة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            _buildOptionCard(
              title: 'مازدا CX-9',
              subtitle: 'اللون: أسود | رقم اللوحة: 12-34567',
              isSelected: selectedCar == 'مازدا CX-9',
              onTap: () => setState(() => selectedCar = 'مازدا CX-9'),
            ),

            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.directions_car, color: AppColors.primary),
              label: const Text('أضف سيارة جديدة', style: TextStyle(color: AppColors.primary)),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BookingPaymentScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('متابعة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionCard({required String title, required String subtitle, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryLight : AppColors.surfaceGrey,
          border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(isSelected ? Icons.check_circle : Icons.circle_outlined, color: AppColors.primary),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}