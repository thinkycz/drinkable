class Shop {
  final String id;
  final String name;
  final String imageUrl;
  final double distance; // in miles
  final double rating;
  final List<String> tags;
  final List<Drink> menu;

  const Shop({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.distance,
    required this.rating,
    required this.tags,
    required this.menu,
  });
}

class Drink {
  final String id;
  final String name;
  final String shopId;
  final String imageUrl;
  final String category;
  final int collectedCount;
  final bool isSeasonal;

  const Drink({
    required this.id,
    required this.name,
    required this.shopId,
    required this.imageUrl,
    required this.category,
    required this.collectedCount,
    this.isSeasonal = false,
  });
}

class Stamp {
  final String id;
  final Drink drink;
  final DateTime collectedAt;
  final bool isRare;

  const Stamp({
    required this.id,
    required this.drink,
    required this.collectedAt,
    this.isRare = false,
  });
}

class UserProfile {
  final String name;
  final String title;
  final String avatarUrl;
  final int level;
  final DateTime memberSince;
  final int drinksDiscovered;
  final List<Stamp> stamps;
  final List<String> favoriteCategories;

  const UserProfile({
    required this.name,
    required this.title,
    required this.avatarUrl,
    required this.level,
    required this.memberSince,
    required this.drinksDiscovered,
    required this.stamps,
    required this.favoriteCategories,
  });
}
