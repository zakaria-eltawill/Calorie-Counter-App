import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/food_entry.dart';
import '../repositories/food_entry_repository.dart';

/// ChangeNotifier managing the list of FoodEntry items.
///
/// Connected to Firestore via FoodEntryRepository for real-time updates.
class FoodEntriesProvider extends ChangeNotifier {
  final FoodEntryRepository repository;
  final String userId;

  FoodEntriesProvider({
    required this.repository,
    required this.userId,
  }) {
    _subscribe();
  }

  final List<FoodEntry> _entries = [];
  StreamSubscription<List<FoodEntry>>? _sub;

  List<FoodEntry> get entries => List.unmodifiable(_entries);

  double get totalCalories =>
      _entries.fold(0, (sum, e) => sum + e.totalCalories);

  void _subscribe() {
    _sub?.cancel();
    _sub = repository.watchEntries(userId).listen(
      (data) {
        _entries
          ..clear()
          ..addAll(data);
        notifyListeners();
      },
      onError: (error) {
        debugPrint('FoodEntriesProvider stream error: $error');
        // Keep existing entries on error
        notifyListeners();
      },
    );
  }

  Future<void> addEntry(FoodEntry entry) {
    return repository.createEntry(userId, entry);
  }

  Future<void> updateEntry(FoodEntry entry) {
    return repository.updateEntry(userId, entry);
  }

  Future<void> deleteEntry(String id) {
    return repository.deleteEntry(userId, id);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

