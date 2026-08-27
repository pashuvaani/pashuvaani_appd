import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Product Details'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.lightMintBg,
                      borderRadius: AppStyles.cardBorderRadius,
                    ),
                    child: const Center(
                      child: Text('💊', style: TextStyle(fontSize: 80)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.softMint,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text('Cattle & Buffalo Feed Supplement', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen, fontSize: 12)),
                      ),
                      const Text('4.9 ⭐ (420 reviews)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('PashuMinerals Forte (1kg)', style: AppStyles.heading1),
                  const SizedBox(height: 8),
                  Row(
                    children: const [
                      Text('₹320', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                      SizedBox(width: 10),
                      Text('₹400', style: TextStyle(fontSize: 16, color: AppColors.secondaryText, decoration: TextDecoration.lineThrough)),
                      SizedBox(width: 10),
                      Text('20% OFF', style: TextStyle(fontSize: 14, color: AppColors.freshLimeAccent, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(height: 30),
                  const Text('Dosage & Administration', style: AppStyles.heading3),
                  const SizedBox(height: 6),
                  const Text(
                    'Feed 50g daily mixed with cattle grain ration or fodder. Boosts milk fat percentage, reproductive health, and bone density.',
                    style: AppStyles.bodyText,
                  ),
                  const SizedBox(height: 16),
                  CustomCard(
                    child: Row(
                      children: const [
                        Icon(Icons.verified_user_outlined, color: AppColors.primaryDeepGreen),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text('Veterinary Certified • 100% Genuine Lab Tested Product', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom Bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: AppColors.cardWhite,
              border: Border(top: BorderSide(color: AppColors.borderDivider)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Add To Cart',
                    isOutlined: true,
                    onPressed: () {
                      Helpers.showSnackBar(context, 'Added PashuMinerals Forte to cart!');
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    text: 'Buy Now',
                    isGradient: true,
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
