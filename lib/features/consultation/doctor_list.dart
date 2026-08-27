import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';

class DoctorListScreen extends StatefulWidget {
  const DoctorListScreen({super.key});

  @override
  State<DoctorListScreen> createState() => _DoctorListScreenState();
}

class _DoctorListScreenState extends State<DoctorListScreen> {
  String _selectedCategory = 'All Vets';

  final List<String> _categories = [
    'All Vets',
    'Cattle & Dairy 🐮',
    'Small Animals 🐶',
    'Poultry 🐔',
    'Equine 🐴'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Certified Veterinarians'),
      ),
      body: Column(
        children: [
          // Category filter
          SizedBox(
            height: 46,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                final isSelected = _selectedCategory == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: isSelected,
                    selectedColor: AppColors.primaryDeepGreen,
                    backgroundColor: AppColors.cardWhite,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.primaryText,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (_) => setState(() => _selectedCategory = cat),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 4,
              itemBuilder: (context, index) {
                final names = ['Dr. Ramesh Patel', 'Dr. Ananya Sharma', 'Dr. Gurpreet Singh', 'Dr. Sunita Deshmukh'];
                final specs = ['Cattle & Dairy Specialist', 'Small Animal Surgeon', 'Poultry Specialist', 'General Vet & Nutrition'];
                final exp = ['14 Yrs Exp', '9 Yrs Exp', '11 Yrs Exp', '16 Yrs Exp'];
                final rating = ['4.9 ⭐ (1240)', '4.8 ⭐ (890)', '4.7 ⭐ (650)', '4.9 ⭐ (1520)'];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.softMint,
                          child: Text(
                            names[index].split(' ')[1][0],
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(names[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 2),
                              Text(specs[index], style: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.w600, fontSize: 13)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text(exp[index], style: AppStyles.subtext),
                                  const SizedBox(width: 10),
                                  Text(rating[index], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primaryText)),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                      textStyle: const TextStyle(fontSize: 12),
                                    ),
                                    onPressed: () => Navigator.pushNamed(context, AppRoutes.appointmentBooking),
                                    child: const Text('Book Consult'),
                                  ),
                                  const SizedBox(width: 8),
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    ),
                                    onPressed: () => Navigator.pushNamed(context, AppRoutes.vetProfile),
                                    child: const Text('View Profile', style: TextStyle(fontSize: 12)),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
