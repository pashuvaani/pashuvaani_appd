import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _selectedLanguage = 'English / हिंदी / ગુજરાતી';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('My Profile & Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          CustomCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.softMint,
                  child: const Text('👨‍🌾', style: TextStyle(fontSize: 32)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Rajesh Kumar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text('Farmer / Cattle Owner', style: TextStyle(color: AppColors.primaryDeepGreen, fontWeight: FontWeight.w600, fontSize: 13)),
                      SizedBox(height: 2),
                      Text('📍 Anand District, Gujarat', style: AppStyles.subtext),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Account & Preferences', style: AppStyles.heading3),
          const SizedBox(height: 10),
          CustomCard(
            onTap: () => Navigator.pushNamed(context, AppRoutes.addPet),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.pets_rounded, color: AppColors.primaryDeepGreen),
              title: Text('My Registered Animals'),
              subtitle: Text('3 Animals (2 Cattle, 1 Dog)'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ),
          ),
          const SizedBox(height: 10),
          CustomCard(
            onTap: () {},
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.translate_rounded, color: AppColors.primaryDeepGreen),
              title: const Text('App Language'),
              subtitle: Text(_selectedLanguage),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ),
          ),
          const SizedBox(height: 10),
          CustomCard(
            onTap: () => Navigator.pushNamed(context, AppRoutes.emergency),
            child: const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.phone_in_talk_rounded, color: AppColors.emergencyRed),
              title: Text('Emergency Hotline Config'),
              subtitle: Text('1-Tap SOS helpline setup'),
              trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16),
            ),
          ),
          const SizedBox(height: 24),
          CustomCard(
            onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.login),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.logout_rounded, color: AppColors.emergencyRed),
                SizedBox(width: 8),
                Text('Log Out', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.emergencyRed)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
