import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

final recentSearchProvider = StateNotifierProvider<RecentSearchController, List<String>>((ref) {
  return RecentSearchController();
});

class RecentSearchController extends StateNotifier<List<String>> {
  RecentSearchController() : super([]) {
    _loadRecentSearches();
  }

  void _loadRecentSearches() {
    final box = Hive.box(AppConstants.weatherBox);
    final searches = box.get(AppConstants.recentSearchesKey, defaultValue: <String>[]);
    state = List<String>.from(searches);
  }

  Future<void> addSearch(String city) async {
    final box = Hive.box(AppConstants.weatherBox);
    final currentSearches = List<String>.from(state);
    
    // Remove if already exists to move to top
    currentSearches.removeWhere((element) => element.toLowerCase() == city.toLowerCase());
    
    // Add to top
    currentSearches.insert(0, city);
    
    // Limit to 5 searches
    if (currentSearches.length > 5) {
      currentSearches.removeLast();
    }

    state = currentSearches;
    await box.put(AppConstants.recentSearchesKey, currentSearches);
  }

  Future<void> removeSearch(String city) async {
    final box = Hive.box(AppConstants.weatherBox);
    final currentSearches = List<String>.from(state);
    currentSearches.remove(city);
    state = currentSearches;
    await box.put(AppConstants.recentSearchesKey, currentSearches);
  }

  Future<void> clearSearches() async {
    final box = Hive.box(AppConstants.weatherBox);
    state = [];
    await box.delete(AppConstants.recentSearchesKey);
  }
}
