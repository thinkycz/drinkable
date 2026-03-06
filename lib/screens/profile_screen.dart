import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/constants.dart';
import '../data/mock_data.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppConstants.defaultPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildAvatar(),
              const SizedBox(height: 16),
              Text(user.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.strawberryPink.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'LEVEL ${user.level}',
                      style: const TextStyle(
                        color: AppColors.darkPink,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(user.title, style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Member since ${DateFormat('MMM yyyy').format(user.memberSince)}',
                style: TextStyle(color: AppColors.textSecondary.withOpacity(0.7), fontSize: 12),
              ),
              const SizedBox(height: 24),
              _buildStatsCards(user.drinksDiscovered, user.stamps.length),
              const SizedBox(height: 32),
              _buildRecentStamps(),
              const SizedBox(height: 32),
              _buildFavoriteCategories(user.favoriteCategories),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.strawberryPink.withOpacity(0.5),
            image: const DecorationImage(
              image: NetworkImage('https://i.pravatar.cc/150?img=5'), // Sample avatar
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: AppColors.strawberryPink,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.edit, color: Colors.white, size: 20),
          ),
        )
      ],
    );
  }

  Widget _buildStatsCards(int discovered, int stamps) {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: AppConstants.cardBorderRadius,
            ),
            child: Column(
              children: [
                const Icon(Icons.wine_bar, color: AppColors.darkPink, size: 28),
                const SizedBox(height: 12),
                Text('$discovered', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const Text('DISCOVERED', style: TextStyle(fontSize: 12, color: AppColors.textSecondary, letterSpacing: 1.2)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.lightPink,
              borderRadius: AppConstants.cardBorderRadius,
            ),
            child: Column(
              children: [
                const Icon(Icons.verified, color: AppColors.darkPink, size: 28),
                const SizedBox(height: 12),
                Text('$stamps', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const Text('STAMPS', style: TextStyle(fontSize: 12, color: AppColors.textSecondary, letterSpacing: 1.2)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentStamps() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Recent Stamps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextButton(
              onPressed: () {},
              child: const Text('View Collection', style: TextStyle(color: AppColors.darkPink)),
            )
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 80,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (context, index) => const SizedBox(width: 16),
            itemBuilder: (context, index) {
              final icons = [Icons.local_florist, Icons.icecream, Icons.waves, Icons.emoji_events, Icons.circle];
              return Container(
                width: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == 4 ? AppColors.lightPink.withOpacity(0.5) : AppColors.strawberryPink.withOpacity(0.5),
                  border: index == 0 ? Border.all(color: AppColors.strawberryPink, width: 2, style: BorderStyle.solid) : null,
                ),
                child: Center(
                  child: Icon(icons[index], color: index == 4 ? Colors.transparent : AppColors.darkPink, size: 32),
                ),
              );
            },
          ),
        )
      ],
    );
  }

  Widget _buildFavoriteCategories(List<String> categories) {
    final Map<String, IconData> categoryIcons = {
      'Bubble Tea': Icons.local_cafe,
      'Smoothies': Icons.blender,
      'Fruit Seltzers': Icons.wine_bar,
      'Matcha': Icons.energy_savings_leaf,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Favorite Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 2.5,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: AppColors.lightPink,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(categoryIcons[cat] ?? Icons.local_cafe, color: AppColors.darkPink, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      cat,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 2,
                    ),
                  )
                ],
              ),
            );
          },
        )
      ],
    );
  }
}
