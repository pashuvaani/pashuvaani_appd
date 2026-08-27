import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_styles.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class EmergencyScreen extends StatelessWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Emergency Vet SOS'),
        backgroundColor: AppColors.cardWhite,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFFDF2F2),
                borderRadius: AppStyles.cardBorderRadius,
                border: Border.all(color: AppColors.emergencyRed, width: 1.5),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: AppColors.emergencyRed,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Color(0x44E74C3C), blurRadius: 20, spreadRadius: 4),
                      ],
                    ),
                    child: const Icon(Icons.emergency_rounded, color: Colors.white, size: 48),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '24/7 Emergency Helpline',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.emergencyRed),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'For acute bloat, calving complications, severe injuries or snake bites.',
                    textAlign: TextAlign.center,
                    style: AppStyles.subtext,
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                    text: 'Call Vet SOS Hotline Now',
                    icon: Icons.phone_in_talk_rounded,
                    backgroundColor: AppColors.emergencyRed,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 10),
                  Text(AppConstants.emergencyHotline, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryText)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Nearby Veterinary Hospitals', style: AppStyles.heading2),
            ),
            const SizedBox(height: 12),
            CustomCard(
              child: ListTile(
                leading: const Icon(Icons.local_hospital_rounded, color: AppColors.primaryDeepGreen, size: 32),
                title: const Text('Anand Veterinary College Hospital', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('2.4 km away • 24 Hours Open'),
                trailing: IconButton(icon: const Icon(Icons.directions_rounded, color: AppColors.primaryDeepGreen), onPressed: () {}),
              ),
            ),
            const SizedBox(height: 10),
            CustomCard(
              child: ListTile(
                leading: const Icon(Icons.local_hospital_rounded, color: AppColors.primaryDeepGreen, size: 32),
                title: const Text('District Animal Husbandry Clinic', style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('5.1 km away • Closes 8 PM'),
                trailing: IconButton(icon: const Icon(Icons.directions_rounded, color: AppColors.primaryDeepGreen), onPressed: () {}),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
