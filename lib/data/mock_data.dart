import '../models/models.dart';

class MockData {
  static final List<String> categories = [
    'All',
    'Matcha',
    'Bubble Tea',
    'Coffee',
    'Seasonal',
    'Smoothies',
    'Fruit Seltzers'
  ];

  static const _placeholderImage = 'https://via.placeholder.com/400';
  static const _avatarPlaceholder = 'https://via.placeholder.com/150';

  static final _mockDrinks = [
    const Drink(
      id: 'd1',
      name: 'Strawberry Matcha Latte',
      shopId: 's1',
      imageUrl: _placeholderImage,
      category: 'Matcha',
      collectedCount: 154,
    ),
    const Drink(
      id: 'd2',
      name: 'Classic Brown Sugar Boba',
      shopId: 's2',
      imageUrl: _placeholderImage,
      category: 'Bubble Tea',
      collectedCount: 302,
    ),
    const Drink(
      id: 'd3',
      name: 'Yuzu Honey Seltzer',
      shopId: 's3',
      imageUrl: _placeholderImage,
      category: 'Fruit Seltzers',
      collectedCount: 89,
      isSeasonal: true,
    ),
    const Drink(
      id: 'd4',
      name: 'Mango Cloud Smoothie',
      shopId: 's1',
      imageUrl: _placeholderImage,
      category: 'Smoothies',
      collectedCount: 210,
    ),
  ];

  static final shops = [
    Shop(
      id: 's1',
      name: 'Matcha & Co',
      imageUrl: _placeholderImage,
      distance: 0.8,
      rating: 4.8,
      tags: ['matcha', 'cafe', 'seasonal'],
      menu: [_mockDrinks[0], _mockDrinks[3]],
    ),
    Shop(
      id: 's2',
      name: 'Boba Bliss',
      imageUrl: _placeholderImage,
      distance: 1.2,
      rating: 4.5,
      tags: ['boba', 'milktea'],
      menu: [_mockDrinks[1]],
    ),
    Shop(
      id: 's3',
      name: 'The Daily Grind',
      imageUrl: _placeholderImage,
      distance: 0.3,
      rating: 4.9,
      tags: ['coffee', 'specialty'],
      menu: [_mockDrinks[2]],
    ),
  ];

  static final currentUser = UserProfile(
    name: 'Strawberry Lover',
    title: 'Drink Explorer',
    avatarUrl: _avatarPlaceholder,
    level: 5,
    memberSince: DateTime(2023, 5),
    drinksDiscovered: 24,
    stamps: [
      Stamp(id: 'st1', drink: _mockDrinks[0], collectedAt: DateTime.now().subtract(const Duration(days: 1))),
      Stamp(id: 'st2', drink: _mockDrinks[1], collectedAt: DateTime.now().subtract(const Duration(days: 3))),
      Stamp(id: 'st3', drink: _mockDrinks[2], collectedAt: DateTime.now().subtract(const Duration(days: 5)), isRare: true),
      Stamp(id: 'st4', drink: _mockDrinks[3], collectedAt: DateTime.now().subtract(const Duration(days: 7))),
      Stamp(id: 'st5', drink: _mockDrinks[0], collectedAt: DateTime.now().subtract(const Duration(days: 10))),
    ],
    favoriteCategories: ['Bubble Tea', 'Smoothies', 'Fruit Seltzers', 'Matcha'],
  );
}
