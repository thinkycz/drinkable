import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/constants.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  final List<Drink> trendingDrinks = MockData.shops.expand((shop) => shop.menu).toList()
    ..sort((a, b) => b.collectedCount.compareTo(a.collectedCount));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trending Drinks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          )
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _buildCategories(),
          ),
          const SliverPadding(
            padding: EdgeInsets.all(16.0),
            sliver: SliverToBoxAdapter(
              child: Text('Top Collected This Week', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return _buildDrinkCard(trendingDrinks[index]);
              },
              childCount: trendingDrinks.length,
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: MockData.categories.length - 1, // Skip 'All'
        itemBuilder: (context, index) {
          final cat = MockData.categories[index + 1];
          final Map<String, IconData> categoryIcons = {
            'Bubble Tea': Icons.local_cafe,
            'Smoothies': Icons.blender,
            'Fruit Seltzers': Icons.wine_bar,
            'Matcha': Icons.energy_savings_leaf,
            'Coffee': Icons.coffee,
            'Seasonal': Icons.ac_unit,
          };
          return Container(
            width: 90,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              children: [
                Container(
                  height: 70,
                  width: 70,
                  decoration: BoxDecoration(
                    color: AppColors.lightPink,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.strawberryPink.withOpacity(0.5), width: 2),
                  ),
                  child: Icon(categoryIcons[cat] ?? Icons.local_drink, color: AppColors.darkPink, size: 32),
                ),
                const SizedBox(height: 8),
                Text(
                  cat,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                )
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDrinkCard(Drink drink) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
      shape: RoundedRectangleBorder(borderRadius: AppConstants.cardBorderRadius),
      child: InkWell(
        borderRadius: AppConstants.cardBorderRadius,
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  image: DecorationImage(
                    image: NetworkImage(drink.imageUrl),
                    fit: BoxFit.cover,
                  ),
                  color: AppColors.milkTeaBeige.withOpacity(0.3),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (drink.isSeasonal)
                      Container(
                        margin: const EdgeInsets.only(bottom: 4),
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('SEASONAL', style: TextStyle(color: Colors.blue, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    Text(drink.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(drink.category, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.verified, color: AppColors.strawberryPink, size: 16),
                        const SizedBox(width: 4),
                        Text('${drink.collectedCount} collected', style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textSecondary)
            ],
          ),
        ),
      ),
    );
  }
}
