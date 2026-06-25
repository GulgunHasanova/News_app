import 'package:hive/hive.dart';
import '../models/article_model.dart';

abstract class ArticleLocalDataSource {
  Future<void> saveBookmark(ArticleModel article);
  Future<void> removeBookmark(ArticleModel article);
  List<ArticleModel> getBookmarks();
  bool isBookmarked(ArticleModel article);
}

class ArticleLocalDataSourceImpl implements ArticleLocalDataSource {
  final Box<ArticleModel> bookmarkBox;

  ArticleLocalDataSourceImpl(this.bookmarkBox);

  String _getKey(ArticleModel article) => article.url ?? article.title;

  @override
  Future<void> saveBookmark(ArticleModel article) async {
    await bookmarkBox.put(_getKey(article), article);
  }

  @override
  Future<void> removeBookmark(ArticleModel article) async {
    await bookmarkBox.delete(_getKey(article));
  }

  @override
  List<ArticleModel> getBookmarks() {
    return bookmarkBox.values.toList();
  }

  @override
  bool isBookmarked(ArticleModel article) {
    return bookmarkBox.containsKey(_getKey(article));
  }
}
