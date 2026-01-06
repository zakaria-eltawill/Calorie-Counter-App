import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service for interacting with USDA FoodData Central API
class UsdaApiService {
  static const String _baseUrl = 'https://api.nal.usda.gov/fdc/v1';
  static const String _apiKey = '91UEh4AQ3NoGAgbSdLh7uCcg4kOdpNbRJrOolnkr';

  /// Search for foods by query string
  /// Returns a list of food items matching the search query
  static Future<List<UsdaFoodItem>> searchFoods(String query) async {
    try {
      final uri = Uri.parse('$_baseUrl/foods/search')
          .replace(queryParameters: {
        'api_key': _apiKey,
        'query': query,
        'pageSize': '50',
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final foods = data['foods'] as List?;
        
        if (foods == null) return [];

        return foods.map((food) => UsdaFoodItem.fromJson(food)).toList();
      } else {
        throw Exception('Failed to search foods: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching foods: $e');
    }
  }

  /// Get detailed information about a specific food by FDC ID
  static Future<UsdaFoodDetails?> getFoodDetails(int fdcId) async {
    try {
      final uri = Uri.parse('$_baseUrl/food/$fdcId')
          .replace(queryParameters: {
        'api_key': _apiKey,
      });

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return UsdaFoodDetails.fromJson(data);
      } else {
        throw Exception('Failed to get food details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error getting food details: $e');
    }
  }
}

/// Model for a food item from search results
class UsdaFoodItem {
  final int fdcId;
  final String description;
  final String? brandOwner;
  final String? dataType;
  final double? calories;

  UsdaFoodItem({
    required this.fdcId,
    required this.description,
    this.brandOwner,
    this.dataType,
    this.calories,
  });

  factory UsdaFoodItem.fromJson(Map<String, dynamic> json) {
    // Extract calories from foodNutrients array
    double? calories;
    if (json['foodNutrients'] != null) {
      try {
        final nutrients = json['foodNutrients'] as List;
        for (var nutrient in nutrients) {
          if (nutrient is Map<String, dynamic>) {
            double? potentialCalories;
            
            // Method 1: Check nutrient object structure (nested format)
            final nutrientInfo = nutrient['nutrient'];
            if (nutrientInfo != null && nutrientInfo is Map) {
              final nutrientId = nutrientInfo['id'];
              final nutrientName = nutrientInfo['name']?.toString().toLowerCase() ?? '';
              final unitName = nutrientInfo['unitName']?.toString().toLowerCase() ?? '';
              
              // Check for Energy nutrient (ID 1008) or Energy in kcal
              if (nutrientId == 1008 || 
                  (nutrientName.contains('energy') && 
                   (unitName == 'kcal' || nutrientName.contains('kcal') || 
                    nutrientName.contains('calorie')))) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Method 2: Check direct nutrient properties (flat format)
            if (potentialCalories == null) {
              final nutrientId = nutrient['nutrientId'];
              final nutrientNumber = nutrient['nutrientNumber'];
              if (nutrientId == 1008 || nutrientNumber == '208' || nutrientNumber == 208) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Method 3: Check by nutrient name only (fallback)
            if (potentialCalories == null) {
              final nutrientName = nutrient['nutrientName']?.toString().toLowerCase() ?? '';
              if (nutrientName.contains('energy') && 
                  (nutrientName.contains('kcal') || nutrientName.contains('calorie'))) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Set calories if we found a valid value (even if 0, as some foods may have 0 calories)
            if (potentialCalories != null && potentialCalories >= 0) {
              calories = potentialCalories;
              break;
            }
          }
        }
      } catch (e) {
        // If parsing fails, calories remains null
      }
    }

    return UsdaFoodItem(
      fdcId: json['fdcId'] as int,
      description: json['description'] as String? ?? '',
      brandOwner: json['brandOwner'] as String?,
      dataType: json['dataType'] as String?,
      calories: calories,
    );
  }
}

/// Model for detailed food information
class UsdaFoodDetails {
  final int fdcId;
  final String description;
  final String? brandOwner;
  final String? dataType;
  final double? calories;
  final String? servingSizeUnit;
  final double? servingSize;

  UsdaFoodDetails({
    required this.fdcId,
    required this.description,
    this.brandOwner,
    this.dataType,
    this.calories,
    this.servingSizeUnit,
    this.servingSize,
  });

  factory UsdaFoodDetails.fromJson(Map<String, dynamic> json) {
    // Extract calories from foodNutrients array
    double? calories;
    if (json['foodNutrients'] != null) {
      try {
        final nutrients = json['foodNutrients'] as List;
        for (var nutrient in nutrients) {
          if (nutrient is Map<String, dynamic>) {
            double? potentialCalories;
            
            // Method 1: Check nutrient object structure (nested format)
            final nutrientInfo = nutrient['nutrient'];
            if (nutrientInfo != null && nutrientInfo is Map) {
              final nutrientId = nutrientInfo['id'];
              final nutrientName = nutrientInfo['name']?.toString().toLowerCase() ?? '';
              final unitName = nutrientInfo['unitName']?.toString().toLowerCase() ?? '';
              
              // Check for Energy nutrient (ID 1008) or Energy in kcal
              if (nutrientId == 1008 || 
                  (nutrientName.contains('energy') && 
                   (unitName == 'kcal' || nutrientName.contains('kcal') || 
                    nutrientName.contains('calorie')))) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Method 2: Check direct nutrient properties (flat format)
            if (potentialCalories == null) {
              final nutrientId = nutrient['nutrientId'];
              final nutrientNumber = nutrient['nutrientNumber'];
              if (nutrientId == 1008 || nutrientNumber == '208' || nutrientNumber == 208) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Method 3: Check by nutrient name only (fallback)
            if (potentialCalories == null) {
              final nutrientName = nutrient['nutrientName']?.toString().toLowerCase() ?? '';
              if (nutrientName.contains('energy') && 
                  (nutrientName.contains('kcal') || nutrientName.contains('calorie'))) {
                final value = nutrient['value'];
                if (value != null) {
                  potentialCalories = (value as num).toDouble();
                }
              }
            }
            
            // Set calories if we found a valid value (even if 0, as some foods may have 0 calories)
            if (potentialCalories != null && potentialCalories >= 0) {
              calories = potentialCalories;
              break;
            }
          }
        }
      } catch (e) {
        // If parsing fails, calories remains null
      }
    }

    // Extract serving size
    String? servingSizeUnit;
    double? servingSize;
    if (json['servingSize'] != null) {
      servingSize = (json['servingSize'] as num).toDouble();
    }
    if (json['servingSizeUnit'] != null) {
      servingSizeUnit = json['servingSizeUnit'] as String;
    }

    return UsdaFoodDetails(
      fdcId: json['fdcId'] as int,
      description: json['description'] as String? ?? '',
      brandOwner: json['brandOwner'] as String?,
      dataType: json['dataType'] as String?,
      calories: calories,
      servingSizeUnit: servingSizeUnit,
      servingSize: servingSize,
    );
  }
}

