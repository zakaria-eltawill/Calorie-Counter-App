/// Local image URLs/paths for food items used in the app.
///
/// Instead of Firebase Storage, we reference bundled asset paths here.
/// Images are stored in `lib/assets/` folder.
class FoodImages {
  FoodImages._();

  // Available food images
  static const String apple = 'lib/assets/delicious-red-apples-studio.jpg';
  static const String banana = 'lib/assets/bananas-white-background.jpg';
  static const String orange = 'lib/assets/fresh-orange-isolated-white-background.jpg';
  static const String grape = 'lib/assets/grape-white-background.jpg';
  static const String rice = 'lib/assets/side-view-plate-with-cooked-rice-with-parsley-table.jpg';

  // Default fallback image (using apple as default)
  static const String defaultImage = apple;

  /// Maps a food name to the appropriate image asset path.
  /// Uses case-insensitive partial matching to find the best match.
  /// Returns null if no matching image is found.
  static String? getImageForFood(String foodName) {
    final name = foodName.toLowerCase().trim();
    
    // Exact or partial matches
    if (name.contains('apple') || name.contains('apples')) {
      return apple;
    } else if (name.contains('banana') || name.contains('bananas')) {
      return banana;
    } else if (name.contains('orange') || name.contains('oranges')) {
      return orange;
    } else if (name.contains('grape') || name.contains('grapes')) {
      return grape;
    } else if (name.contains('rice')) {
      return rice;
    }
    
    // No match found
    return null;
  }

  /// Checks if a food name has a matching image in assets.
  static bool hasImageForFood(String foodName) {
    return getImageForFood(foodName) != null;
  }

  static const List<String> all = [
    apple,
    banana,
    orange,
    grape,
    rice,
  ];
}


