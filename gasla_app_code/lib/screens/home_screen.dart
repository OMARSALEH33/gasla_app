import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../services/address_store.dart';
import 'location/address_picker_sheet.dart';

/// الشاشة الرئيسية - فيها قسم "مواقعي" يلي طلبته
/// (تقدر تضيف باقي محتوى الرئيسية تحت أو فوق هاد القسم بكل حرية)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListenableBuilder(
        listenable: AddressStore.instance,
        builder: (context, _) {
          final addresses = AddressStore.instance.addresses;
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            children: [
              const Text(
                'مواقعي',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 4),
              const Text(
                'اختار من مواقعك المحفوظة أو أضف موقع جديد',
                style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),

              // زر إضافة موقع جديد
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                onTap: () => AddressPickerSheet.show(context),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_location_alt_outlined, color: AppColors.primary),
                      SizedBox(width: 10,),
                      Text(
                        'إضافة موقع جديد',
                        style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary),
                      ),
                    ],
                  ),
                ),
              ),
              ),
              const SizedBox(height: 8),

              // قائمة المواقع المحفوظة (البيت، الشغل، إلخ)
              if (addresses.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30),
                  child: Center(
                    child: Text(
                      'ما في مواقع محفوظة لسا',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                )
              else
                ...addresses.map((address) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceGrey,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () => AddressStore.instance.removeAddress(address.id),
                              icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.danger),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(address.label,
                                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                                  const SizedBox(height: 3),
                                  Text(
                                    address.fullAddress.isEmpty ? 'بدون تفاصيل عنوان' : address.fullAddress,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(address.icon, size: 18, color: AppColors.primary),
                            ),
                          ],
                        ),
                      ),
                    )),
            ],
          );
        },
      ),
    );
  }
}
