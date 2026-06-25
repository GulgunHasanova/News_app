import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ArticleFontSize { small, medium, large }

class FontSizeNotifier extends Notifier<ArticleFontSize> {
  @override
  ArticleFontSize build() => ArticleFontSize.medium;

  void update(ArticleFontSize newSize) {
    state = newSize;
  }
}

final fontSizeProvider = NotifierProvider<FontSizeNotifier, ArticleFontSize>(() {
  return FontSizeNotifier();
});

extension ArticleFontSizeExtension on ArticleFontSize {
  double get size {
    switch (this) {
      case ArticleFontSize.small: return 14.0;
      case ArticleFontSize.medium: return 16.0;
      case ArticleFontSize.large: return 20.0;
    }
  }
}
