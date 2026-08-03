import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'bo_location_car_screen.dart';

class BookingAddonsScreen extends StatefulWidget {
  const BookingAddonsScreen({super.key});

  @override
  State<BookingAddonsScreen> createState() => _BookingAddonsScreenState();
}

class _BookingAddonsScreenState extends State<BookingAddonsScreen> {
  final Map<String, int> addonsCount = {
    'مناديل': 0,
    'معطر احترافي': 0,
    'مناديل مبللة': 0,
  };

  final Map<String, double> addonsPrices = {
    'مناديل': 1.0,
    'معطر احترافي': 2.5,
    'مناديل مبللة': 1.5,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('الخدمات الإضافية', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: addonsCount.keys.map((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
                              onPressed: () => setState(() => addonsCount[item] = addonsCount[item]! + 1),
                            ),
                            Text('${addonsCount[item]}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline, color: AppColors.danger),
                              onPressed: () {
                                if (addonsCount[item]! > 0) {
                                  setState(() => addonsCount[item] = addonsCount[item]! - 1);
                                }
                              },
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(item, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            Text('${addonsPrices[item]} د.أ', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const BookingLocationCarScreen()),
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
}