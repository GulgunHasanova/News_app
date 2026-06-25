import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Initialize in main.dart');
});

final favoriteCategoriesProvider = NotifierProvider<FavoriteCategoriesNotifier, List<String>>(() {
  return FavoriteCategoriesNotifier();
});

class FavoriteCategoriesNotifier extends Notifier<List<String>> {
  @override
  List<String> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getStringList('favoriteCategories') ?? [];
  }

  void toggleCategory(String category) {
    if (state.contains(category)) {
      state = state.where((c) => c != category).toList();
    } else {
      state = [...state, category];
    }
    final prefs = ref.read(sharedPreferencesProvider);
    prefs.setStringList('favoriteCategories', state);
  }
}
