import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../data/mock/mock_doctors.dart';
import '../../shared/widgets/custom_card.dart';

class VetTeamScreen extends StatefulWidget {
  const VetTeamScreen({super.key});

  @override
  State<VetTeamScreen> createState() => _VetTeamScreenState();
}

class _VetTeamScreenState extends State<VetTeamScreen> {
  String _selectedFilter = 'All Specialists';

  final List<String> _filters = ['All Specialists', 'Cattle & Dairy 🐮', 'Small Animals 🐶', 'Poultry 🐔'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Veterinary Medical Team'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search doctor by name or specialty...',
                prefixIcon: const Icon(Icons.search_rounded),
                fillColor: AppColors.cardWhite,
                filled: true,
              ),
            ),
          ),
          SizedBox(
            height: 40,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _filters.length,
              itemBuilder: (context, idx) {
                final f = _filters[idx];
                final isSelected = _selectedFilter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: isSelected,
                    selectedColor: AppColors.primaryDeepGreen,
                    backgroundColor: AppColors.cardWhite,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.primaryText),
                    onSelected: (_) => setState(() => _selectedFilter = f),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: MockDoctors.doctors.length,
              itemBuilder: (context, index) {
                final doc = MockDoctors.doctors[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CustomCard(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.doctorProfile),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.softMint,
                          child: Text(
                            doc.name.contains('Ramesh') ? '👨‍⚕️' : '👩‍⚕️',
                            style: const TextStyle(fontSize: 26),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(doc.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              Text(doc.specialty, style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.w600, fontSize: 12)),
                              const SizedBox(height: 4),
                              Text('${doc.experienceYears} Yrs Exp • ${doc.rating} ⭐ (${doc.totalConsultations})', style: AppStyles.subtext.copyWith(fontSize: 11)),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                            textStyle: const TextStyle(fontSize: 12),
                          ),
                          onPressed: () => Navigator.pushNamed(context, AppRoutes.appointmentBooking),
                          child: const Text('Book'),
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
