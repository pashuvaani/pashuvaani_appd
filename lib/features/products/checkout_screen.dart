import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/helpers.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_card.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _paymentMethod = 'UPI / GPay / PhonePe';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Checkout'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Delivery Address', style: AppStyles.heading3),
            const SizedBox(height: 8),
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Rajesh Kumar • +91 9876543210', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  SizedBox(height: 4),
                  Text('House 42, Near Anand Dairy Colony, Anand, Gujarat - 388001', style: AppStyles.subtext),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Payment Method', style: AppStyles.heading3),
            const SizedBox(height: 8),
            CustomCard(
              child: Column(
                children: [
                  RadioListTile<String>(
                    value: 'UPI / GPay / PhonePe',
                    groupValue: _paymentMethod,
                    title: const Text('UPI (GPay / PhonePe / Paytm)'),
                    activeColor: AppColors.primaryDeepGreen,
                    onChanged: (val) => setState(() => _paymentMethod = val!),
                  ),
                  const Divider(),
                  RadioListTile<String>(
                    value: 'Cash on Delivery',
                    groupValue: _paymentMethod,
                    title: const Text('Cash on Delivery (Pay at Farm/Home)'),
                    activeColor: AppColors.primaryDeepGreen,
                    onChanged: (val) => setState(() => _paymentMethod = val!),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                text: 'Place Order • ₹320',
                isGradient: true,
                onPressed: () {
                  Helpers.showSnackBar(context, 'Order placed successfully! Track status in Profile.');
                  Navigator.popUntil(context, ModalRoute.withName(AppRoutes.home));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
