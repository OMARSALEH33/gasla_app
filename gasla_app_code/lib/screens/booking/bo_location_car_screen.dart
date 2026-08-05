import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../models/saved_address.dart';
import '../../services/address_store.dart';
import '../../services/car_store.dart';
import '../location/address_picker_sheet.dart';
import 'bo_payment_screen.dart';

class BookingLocationCarScreen extends StatefulWidget {
  const BookingLocationCarScreen({super.key});

  @override
  State<BookingLocationCarScreen> createState() => _BookingLocationCarScreenState();
}

class _BookingLocationCarScreenState extends State<BookingLocationCarScreen> {
  SavedAddress? selectedAddress;
  CarModel? selectedCar;

  void _showAddCarBottomSheet() {
    final titleController = TextEditingController();
    final plateController = TextEditingController();
    final colorController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            top: 20,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إضافة سيارة جديدة',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: titleController,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  labelText: 'موديل السيارة (مثال: تويوتا كامري)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: plateController,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  labelText: 'رقم اللوحة (مثال: 88765-99)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: colorController,
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  labelText: 'لون السيارة (مثال: أبيض)',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty && plateController.text.isNotEmpty) {
                      final newCar = CarModel(
                        id: DateTime.now().toString(),
                        title: titleController.text,
                        plateNumber: plateController.text,
                        color: colorController.text.isEmpty ? 'غير محدد' : colorController.text,
                      );

                      CarStore.instance.addCar(newCar);

                      setState(() {
                        selectedCar = newCar;
                      });

                      Navigator.pop(ctx);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('حفظ السيارة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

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
            // ================= قسم الموقع =================
            const Text('اختر الموقع المحفوظ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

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
              onPressed: () => AddressPickerSheet.show(context),
              icon: const Icon(Icons.add_location_alt, color: AppColors.primary),
              label: const Text('إضافة موقع جديد', style: TextStyle(color: AppColors.primary)),
            ),

            const SizedBox(height: 24),

            // ================= قسم السيارة =================
            const Text('اختر السيارة', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            ListenableBuilder(
              listenable: CarStore.instance,
              builder: (context, _) {
                final cars = CarStore.instance.cars;

                // تحديث التحديد الاعتمادي بحسب المعرّف ID
                final isCurrentSelectedValid = selectedCar != null && cars.any((c) => c.id == selectedCar!.id);

                if (cars.isNotEmpty && !isCurrentSelectedValid) {
                  selectedCar = cars.first;
                } else if (cars.isEmpty) {
                  selectedCar = null;
                }

                if (cars.isEmpty) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'لا يوجد سيارات محفوظة حالياً، يمكنك إضافة سيارة جديدة بالأسفل',
                      style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                return Column(
                  children: cars.map((car) {
                    final isSelected = selectedCar?.id == car.id;
                    return _buildOptionCard(
                      title: car.title,
                      subtitle: 'اللون: ${car.color} | رقم اللوحة: ${car.plateNumber}',
                      isSelected: isSelected,
                      onTap: () => setState(() => selectedCar = car),
                    );
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: _showAddCarBottomSheet,
              icon: const Icon(Icons.directions_car, color: AppColors.primary),
              label: const Text('أضف سيارة جديدة', style: TextStyle(color: AppColors.primary)),
            ),

            const SizedBox(height: 30),

            // تفعيل الزر عند اختيار السيارة والموقع معاً
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (selectedCar != null && selectedAddress != null)
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const BookingPaymentScreen()),
                        );
                      }
                    : null,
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