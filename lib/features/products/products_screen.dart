import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_styles.dart';
import '../../core/routes/app_routes.dart';
import '../../shared/widgets/custom_card.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _selectedCategory = 'All';
  final List<String> _categories = ['All', 'Supplements', 'Medicines', 'Food', 'Accessories', 'Livestock Essentials'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackground,
      appBar: AppBar(
        title: const Text('Pashu Store & Pharmacy'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search minerals, feed, medicines...',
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
              itemCount: _categories.length,
              itemBuilder: (context, idx) {
                final c = _categories[idx];
                final isSelected = _selectedCategory == c;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(c),
                    selected: isSelected,
                    selectedColor: AppColors.primaryDeepGreen,
                    backgroundColor: AppColors.cardWhite,
                    labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.primaryText),
                    onSelected: (_) => setState(() => _selectedCategory = c),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final names = ['PashuMinerals Forte 1kg', 'Calcium Gel 300ml', 'Broad Dewormer Bolus', 'Canine Multivitamin'];
                final prices = ['₹320', '₹250', '₹180', '₹650'];
                final badges = ['Cattle & Buffalo', 'Dairy Cows', 'Rx Prescription', 'Dogs & Pets'];

                return GestureDetector(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.productDetail),
                  child: CustomCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightMintBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Text('💊', style: TextStyle(fontSize: 42)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.softMint,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(badges[index], style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                        ),
                        const SizedBox(height: 6),
                        Text(names[index], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(prices[index], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primaryDeepGreen)),
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: const BoxDecoration(
                                color: AppColors.primaryDeepGreen,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white, size: 16),
                            ),
                          ],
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
