import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/article.dart';
import 'repository_provider.dart';

class CountryNotifier extends Notifier<String> {
  @override
  String build() => 'us';
  
  void update(String newState) {
    state = newState;
  }
}

final countryProvider = NotifierProvider<CountryNotifier, String>(() {
  return CountryNotifier();
});

class CategoryNotifier extends Notifier<String> {
  @override
  String build() => 'general';

  void update(String newState) {
    state = newState;
  }
}

final categoryProvider = NotifierProvider<CategoryNotifier, String>(() {
  return CategoryNotifier();
});

final topHeadlinesProvider = FutureProvider<List<Article>>((ref) async {
  final repository = ref.watch(articleRepositoryProvider);
  final country = ref.watch(countryProvider);
  
  final result = await repository.getTopHeadlines(country: country);
  return result.fold(
    (error) => throw error,
    (articles) => articles,
  );
});

final categoryNewsProvider = FutureProvider<List<Article>>((ref) async {
  final repository = ref.watch(articleRepositoryProvider);
  final category = ref.watch(categoryProvider);
  
  final result = await repository.getCategoryNews(category: category);
  return result.fold(
    (error) => throw error,
    (articles) => articles,
  );
});
