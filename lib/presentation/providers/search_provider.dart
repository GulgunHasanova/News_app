import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/article.dart';
import 'repository_provider.dart';

class SearchState {
  final List<Article> articles;
  final bool isLoading;
  final bool hasReachedMax;
  final int page;
  final String query;
  final String? error;

  SearchState({
    this.articles = const [],
    this.isLoading = false,
    this.hasReachedMax = false,
    this.page = 1,
    this.query = '',
    this.error,
  });

  SearchState copyWith({
    List<Article>? articles,
    bool? isLoading,
    bool? hasReachedMax,
    int? page,
    String? query,
    String? error,
  }) {
    return SearchState(
      articles: articles ?? this.articles,
      isLoading: isLoading ?? this.isLoading,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      page: page ?? this.page,
      query: query ?? this.query,
      error: error,
    );
  }
}

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() {
    return SearchState();
  }

  Future<void> search(String query) async {
    if (query.isEmpty) {
      state = SearchState();
      return;
    }
    
    state = SearchState(query: query, isLoading: true);
    
    final repository = ref.read(articleRepositoryProvider);
    final result = await repository.searchArticles(query: query, page: 1);
    
    result.fold(
      (error) => state = state.copyWith(isLoading: false, error: error.message),
      (articles) => state = state.copyWith(
        isLoading: false,
        articles: articles,
        hasReachedMax: articles.isEmpty || articles.length < 20,
      ),
    );
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.hasReachedMax || state.query.isEmpty) return;

    final nextPage = state.page + 1;
    state = state.copyWith(isLoading: true, page: nextPage);
    
    final repository = ref.read(articleRepositoryProvider);
    final result = await repository.searchArticles(query: state.query, page: nextPage);
    
    result.fold(
      (error) => state = state.copyWith(isLoading: false, error: error.message),
      (newArticles) {
        state = state.copyWith(
          isLoading: false,
          articles: [...state.articles, ...newArticles],
          hasReachedMax: newArticles.isEmpty || newArticles.length < 20,
        );
      },
    );
  }
}

final searchProvider = NotifierProvider<SearchNotifier, SearchState>(() {
  return SearchNotifier();
});
