import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class ConsultationScreen extends StatelessWidget {
  const ConsultationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Veterinary Consultation'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Instant Consultation Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.mainGradient,
                borderRadius: AppStyles.cardBorderRadius,
                boxShadow: const [AppStyles.glowShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.freshLimeAccent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('⚡ LIVE NOW', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppColors.primaryDeepGreen)),
                      ),
                      const Spacer(),
                      const Icon(Icons.video_call_rounded, color: Colors.white, size: 30),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Instant Tele-Vet Consultation',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Connect with an expert Livestock or Small Animal Vet in under 3 minutes.',
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    text: 'Connect Now • ₹350',
                    backgroundColor: Colors.white,
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.videoCall);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Book Scheduled Consultation', style: AppStyles.heading2),
            const SizedBox(height: 12),
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.doctorList),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppColors.softMint,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.people_alt_rounded, color: AppColors.primaryDeepGreen),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Browse Expert Vets', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Choose specialist by cattle breed or pet species', style: AppStyles.subtext),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.secondaryText),
                ],
              ),
            ),
            const SizedBox(height: 14),
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.appointmentBooking),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: AppColors.softMint,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.calendar_month_rounded, color: AppColors.primaryDeepGreen),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Schedule Appointment', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('Select date, slot & share symptom notes', style: AppStyles.subtext),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.secondaryText),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Upcoming Appointments', style: AppStyles.heading2),
            const SizedBox(height: 12),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('🐮 Gauri (Holstein Cow)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.softMint,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('Tomorrow • 10:30 AM', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('Doctor: Dr. Ramesh Patel (Cattle Specialist)', style: AppStyles.subtext),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Type: Video Consultation', style: TextStyle(fontSize: 12, color: AppColors.primaryGreen, fontWeight: FontWeight.w600)),
                      TextButton(
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.videoCall),
                        child: const Text('Join Waiting Room'),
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
  }
}
