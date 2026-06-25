import 'package:dartz/dartz.dart';
import '../../core/network/api_exception.dart';
import '../entities/article.dart';

abstract class ArticleRepository {
  Future<Either<ApiException, List<Article>>> getTopHeadlines({String country = 'us'});
  Future<Either<ApiException, List<Article>>> getCategoryNews({required String category});
  Future<Either<ApiException, List<Article>>> searchArticles({required String query, int page = 1});
  
  Future<void> saveBookmark(Article article);
  Future<void> removeBookmark(Article article);
  List<Article> getBookmarks();
  bool isBookmarked(Article article);
}
