import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/constants.dart';
import '../data/mock_data.dart';
import '../models/models.dart';

class StampsScreen extends StatelessWidget {
  const StampsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockData.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Stamp Book', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: AppConstants.defaultPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressCard(user.stamps.length),
              const SizedBox(height: 32),
              const Text('Recent Collections', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildStampGrid(user.stamps),
              const SizedBox(height: 32),
              const Text('Rare & Seasonal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              _buildStampGrid(user.stamps.where((s) => s.isRare).toList()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressCard(int collected) {
    int target = ((collected / 10).floor() + 1) * 10;
    double progress = collected / target;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.matchaGreen.withOpacity(0.3),
        borderRadius: AppConstants.cardBorderRadius,
        border: Border.all(color: AppColors.darkMatcha.withOpacity(0.5), width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Journey to Next Level', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.darkMatcha)),
              Text('$collected / $target', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.darkMatcha)),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white,
              color: AppColors.darkMatcha,
              minHeight: 12,
            ),
          ),
          const SizedBox(height: 16),
          const Text('Collect more drinks to unlock special badges!', style: TextStyle(color: AppColors.darkMatcha, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildStampGrid(List<Stamp> stamps) {
    if (stamps.isEmpty) {
      return Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.lightPink,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.strawberryPink.withOpacity(0.3), width: 1, style: BorderStyle.solid),
        ),
        child: const Center(
          child: Text('No stamps yet. Start discovering!', style: TextStyle(color: AppColors.textSecondary)),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: stamps.length,
      itemBuilder: (context, index) {
        final stamp = stamps[index];
        return _buildStampItem(stamp);
      },
    );
  }

  Widget _buildStampItem(Stamp stamp) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: stamp.isRare ? AppColors.primaryBlue.withOpacity(0.2) : AppColors.lightPink,
            border: Border.all(
              color: stamp.isRare ? AppColors.primaryBlue : AppColors.strawberryPink,
              width: stamp.isRare ? 3 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: stamp.isRare ? AppColors.primaryBlue.withOpacity(0.2) : AppColors.strawberryPink.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Center(
            child: Icon(
              stamp.isRare ? Icons.star : Icons.local_drink,
              color: stamp.isRare ? AppColors.primaryBlue : AppColors.darkPink,
              size: 40,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          stamp.drink.name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
