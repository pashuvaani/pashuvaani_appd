import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                CustomCard(
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.lightMintBg,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(child: Text('💊', style: TextStyle(fontSize: 30))),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('PashuMinerals Forte (1kg)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                            SizedBox(height: 4),
                            Text('Qty: 1 • ₹320', style: TextStyle(color: AppColors.primaryDeepGreen, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded, color: AppColors.emergencyRed),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                CustomCard(
                  child: Column(
                    children: const [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text('Items Total'), Text('₹320')],
                      ),
                      SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [Text('Delivery Charge'), Text('FREE', style: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold))],
                      ),
                      Divider(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Grand Total', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text('₹320', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.primaryDeepGreen)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.cardWhite,
            child: SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Proceed To Checkout • ₹320',
                isGradient: true,
                onPressed: () => Navigator.pushNamed(context, AppRoutes.checkout),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
