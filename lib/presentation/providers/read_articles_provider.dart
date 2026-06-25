import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'preferences_provider.dart';

final readArticlesProvider = NotifierProvider<ReadArticlesNotifier, Set<String>>(() {
  return ReadArticlesNotifier();
});

class ReadArticlesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getStringList('readArticles')?.toSet() ?? {};
  }

  void markAsRead(String url) {
    if (!state.contains(url)) {
      state = {...state, url};
      final prefs = ref.read(sharedPreferencesProvider);
      prefs.setStringList('readArticles', state.toList());
    }
  }
}
