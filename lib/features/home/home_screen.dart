import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/components/bottom_nav_bar.dart';
import '../../shared/components/pet_avatar.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBottomNavIndex = 0;
  String _selectedAnimalFilter = 'All Animals';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        backgroundColor: AppColors.cardWhite,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                gradient: AppColors.brandSignatureGradient,
                shape: BoxShape.circle,
              ),
              child: const Text('🐮', style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('PashuVaani', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                Text('Anand, Gujarat 📍', style: AppStyles.subtext.copyWith(fontSize: 11)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: AppColors.primaryText),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('FMD Vaccination due tomorrow for Gauri 🐮')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gopu AI Hero Banner
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.gopuAi),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: AppColors.mainGradient,
                  borderRadius: AppStyles.cardBorderRadius,
                  boxShadow: const [AppStyles.glowShadow],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.freshLimeAccent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text('✨ GOPU AI ASSISTANT', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Ask Gopu AI About Animal Health',
                            style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Diagnose symptoms, milk yield tips & feed dosage in Hindi/Gujarati/English.',
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('Start Chat 🐮', style: TextStyle(color: AppColors.primaryDeepGreen, fontWeight: FontWeight.bold, fontSize: 12)),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward_rounded, size: 14, color: AppColors.primaryDeepGreen),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.white24,
                        shape: BoxShape.circle,
                      ),
                      child: const Text('🐮', style: TextStyle(fontSize: 48)),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Emergency Call Quick Action Bar
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.emergency),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFDF2F2),
                  borderRadius: AppStyles.cardBorderRadius,
                  border: Border.all(color: AppColors.emergencyRed, width: 1),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.emergencyRed,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.phone_in_talk_rounded, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('24/7 Emergency Vet SOS', style: TextStyle(color: AppColors.emergencyRed, fontWeight: FontWeight.bold, fontSize: 15)),
                          Text('Connect instantly for acute animal illness', style: TextStyle(fontSize: 12, color: AppColors.secondaryText)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, color: AppColors.emergencyRed, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // My Animals & Livestock Horizontal Selector
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('My Animals & Livestock', style: AppStyles.heading2),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.addPet),
                  child: const Text('+ Add Animal', style: TextStyle(color: AppColors.primaryDeepGreen, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.petProfile),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: const [
                          PetAvatar(species: 'Cattle', isSelected: true),
                          SizedBox(height: 4),
                          Text('Gauri 🐮', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text('Cow', style: AppStyles.subtext),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.petProfile),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: const [
                          PetAvatar(species: 'Dog'),
                          SizedBox(height: 4),
                          Text('Sheru 🐶', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text('Dog', style: AppStyles.subtext),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, AppRoutes.petProfile),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Column(
                        children: const [
                          PetAvatar(species: 'Buffalo'),
                          SizedBox(height: 4),
                          Text('Moti 🦬', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                          Text('Buffalo', style: AppStyles.subtext),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Services Grid
            const Text('Tele-Vet Services', style: AppStyles.heading2),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.4,
              children: [
                _buildServiceCard(
                  title: 'Video Consult 🩺',
                  subtitle: 'Instant Vet call',
                  color: AppColors.softMint,
                  icon: Icons.video_call_rounded,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.consultation),
                ),
                _buildServiceCard(
                  title: 'Find Vet Team 👨‍⚕️',
                  subtitle: 'Book specialist',
                  color: AppColors.lightMintBg,
                  icon: Icons.badge_rounded,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.doctorList),
                ),
                _buildServiceCard(
                  title: 'Pharmacy 💊',
                  subtitle: 'Feed & Medicines',
                  color: AppColors.softMint,
                  icon: Icons.medication_rounded,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.productList),
                ),
                _buildServiceCard(
                  title: 'Vaccination 💉',
                  subtitle: 'Track schedules',
                  color: AppColors.lightMintBg,
                  icon: Icons.vaccines_rounded,
                  onTap: () => Navigator.pushNamed(context, AppRoutes.vaccination),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Featured Veterinarians
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Featured Specialists', style: AppStyles.heading2),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, AppRoutes.doctorList),
                  child: const Text('View All', style: TextStyle(color: AppColors.primaryDeepGreen)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            CustomCard(
              onTap: () => Navigator.pushNamed(context, AppRoutes.vetProfile),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.softMint,
                    child: const Text('👨‍⚕️', style: TextStyle(fontSize: 24)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Dr. Ramesh Patel', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                        Text('Cattle & Dairy Specialist • 14 Yrs Exp', style: TextStyle(color: AppColors.primaryGreen, fontSize: 12)),
                        SizedBox(height: 2),
                        Text('4.9 ⭐ (1,240 Consultations)', style: AppStyles.subtext),
                      ],
                    ),
                  ),
                  CustomButton(
                    text: 'Consult',
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.appointmentBooking),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentBottomNavIndex,
        onTap: (index) {
          setState(() => _currentBottomNavIndex = index);
          if (index == 1) Navigator.pushNamed(context, AppRoutes.gopuAi);
          if (index == 2) Navigator.pushNamed(context, AppRoutes.consultation);
          if (index == 3) Navigator.pushNamed(context, AppRoutes.productList);
          if (index == 4) Navigator.pushNamed(context, AppRoutes.profile);
        },
      ),
    );
  }

  Widget _buildServiceCard({
    required String title,
    required String subtitle,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.cardWhite,
          borderRadius: AppStyles.cardBorderRadius,
          border: Border.all(color: AppColors.borderDivider),
          boxShadow: const [AppStyles.cardShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primaryDeepGreen, size: 26),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(subtitle, style: AppStyles.subtext.copyWith(fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
