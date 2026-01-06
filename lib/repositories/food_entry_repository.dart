import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/food_entry.dart';

/// Repository responsible for CRUD operations on FoodEntry documents.
///
/// Firestore structure:
/// - Collection: users/{userId}/foodEntries
class FoodEntryRepository {
  final FirebaseFirestore _firestore;

  FoodEntryRepository(FirebaseFirestore firestore) : _firestore = firestore;

  CollectionReference<Map<String, dynamic>> _collection(String userId) {
    return _firestore.collection('users').doc(userId).collection('foodEntries');
  }

  Stream<List<FoodEntry>> watchEntries(String userId) {
    return _collection(userId)
        .snapshots()
        .map(
          (snapshot) {
            try {
              final entries = snapshot.docs
                  .map(
                    (doc) {
                      try {
                        final data = doc.data();
                        // Handle Timestamp conversion safely
                        Timestamp createdAtTimestamp;
                        Timestamp updatedAtTimestamp;

                        if (data['createdAt'] is Timestamp) {
                          createdAtTimestamp = data['createdAt'] as Timestamp;
                        } else if (data['createdAt'] != null) {
                          // Fallback: try to parse as string
                          try {
                            final date = DateTime.parse(data['createdAt'].toString());
                            createdAtTimestamp = Timestamp.fromDate(date);
                          } catch (e) {
                            debugPrint('Error parsing createdAt: $e');
                            createdAtTimestamp = Timestamp.now();
                          }
                        } else {
                          createdAtTimestamp = Timestamp.now();
                        }

                        if (data['updatedAt'] is Timestamp) {
                          updatedAtTimestamp = data['updatedAt'] as Timestamp;
                        } else if (data['updatedAt'] != null) {
                          try {
                            final date = DateTime.parse(data['updatedAt'].toString());
                            updatedAtTimestamp = Timestamp.fromDate(date);
                          } catch (e) {
                            debugPrint('Error parsing updatedAt: $e');
                            updatedAtTimestamp = Timestamp.now();
                          }
                        } else {
                          updatedAtTimestamp = Timestamp.now();
                        }

                        return FoodEntry.fromJson({
                          'id': doc.id,
                          'name': data['name'] as String? ?? '',
                          'description': data['description'] as String? ?? '',
                          'imageUrl': data['imageUrl'] as String? ?? '',
                          'createdAt': createdAtTimestamp.toDate().toIso8601String(),
                          'updatedAt': updatedAtTimestamp.toDate().toIso8601String(),
                          'calories': (data['calories'] as num?)?.toDouble() ?? 0.0,
                          'quantity': (data['quantity'] as num?)?.toDouble() ?? 1.0,
                          'unit': data['unit'] as String? ?? 'serving',
                          'mealType': data['mealType'] as String? ?? 'Other',
                          'tags': (data['tags'] as List<dynamic>? ?? const [])
                              .map((e) => e.toString())
                              .toList(),
                        });
                      } catch (e) {
                        // Log error but continue processing other docs
                        debugPrint('Error parsing document ${doc.id}: $e');
                        return null;
                      }
                    },
                  )
                  .whereType<FoodEntry>()
                  .where((entry) => entry.name.isNotEmpty)
                  .toList();

              // Sort by createdAt descending (newest first)
              entries.sort((a, b) => b.createdAt.compareTo(a.createdAt));
              return entries;
            } catch (e) {
              debugPrint('Error in watchEntries stream: $e');
              return <FoodEntry>[];
            }
          },
        )
        .handleError((error) {
          debugPrint('Firestore stream error: $error');
          return <FoodEntry>[];
        });
  }

  Future<void> createEntry(String userId, FoodEntry entry) async {
    try {
      final json = entry.toJson();
      // Convert ISO8601 strings to Firestore Timestamps
      json['createdAt'] = Timestamp.fromDate(entry.createdAt);
      json['updatedAt'] = Timestamp.fromDate(entry.updatedAt);
      await _collection(userId).doc(entry.id).set(json);
    } catch (e) {
      throw Exception('Failed to create entry: $e');
    }
  }

  Future<void> updateEntry(String userId, FoodEntry entry) async {
    final json = entry.toJson();
    // Convert ISO8601 strings to Firestore Timestamps
    json['createdAt'] = Timestamp.fromDate(entry.createdAt);
    json['updatedAt'] = Timestamp.fromDate(entry.updatedAt);
    await _collection(userId).doc(entry.id).update(json);
  }

  Future<void> deleteEntry(String userId, String entryId) async {
    await _collection(userId).doc(entryId).delete();
  }
}


