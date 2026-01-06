import 'package:meta/meta.dart';

/// Core data model for a calorie counter entry.
///
/// This adapts the "Character" requirements from the project brief:
/// - Basic info: name, description, imageUrl
/// - Metadata: createdAt, updatedAt
/// - Attributes: calories, quantity, mealType, tags
@immutable
class FoodEntry {
  final String id;
  final String name;
  final String description;
  final String imageUrl;

  final DateTime createdAt;
  final DateTime updatedAt;

  final double calories;
  final double quantity; // e.g. number of servings
  final String unit; // e.g. "serving", "g"
  final String mealType; // e.g. "Breakfast", "Lunch"
  final List<String> tags;

  const FoodEntry({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.calories,
    required this.quantity,
    required this.unit,
    required this.mealType,
    required this.tags,
  });

  double get totalCalories => calories * quantity;

  FoodEntry copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    double? calories,
    double? quantity,
    String? unit,
    String? mealType,
    List<String>? tags,
  }) {
    return FoodEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      calories: calories ?? this.calories,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      mealType: mealType ?? this.mealType,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'calories': calories,
      'quantity': quantity,
      'unit': unit,
      'mealType': mealType,
      'tags': tags,
    };
  }

  factory FoodEntry.fromJson(Map<String, dynamic> json) {
    return FoodEntry(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      calories: (json['calories'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String? ?? 'serving',
      mealType: json['mealType'] as String? ?? 'Other',
      tags: (json['tags'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}


