import 'package:dartz/dartz.dart';
import '../../core/network/api_exception.dart';
import '../../domain/entities/article.dart';
import '../../domain/repositories/article_repository.dart';
import '../datasources/article_local_data_source.dart';
import '../datasources/article_remote_data_source.dart';
import '../models/article_model.dart';

class ArticleRepositoryImpl implements ArticleRepository {
  final ArticleRemoteDataSource remoteDataSource;
  final ArticleLocalDataSource localDataSource;

  ArticleRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<ApiException, List<Article>>> getTopHeadlines({String country = 'us'}) async {
    try {
      final result = await remoteDataSource.getTopHeadlines(country);
      return Right(result);
    } catch (e) {
      if (e is ApiException) return Left(e);
      return Left(ApiException(e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Article>>> getCategoryNews({required String category}) async {
    try {
      final result = await remoteDataSource.getCategoryNews(category);
      return Right(result);
    } catch (e) {
      if (e is ApiException) return Left(e);
      return Left(ApiException(e.toString()));
    }
  }

  @override
  Future<Either<ApiException, List<Article>>> searchArticles({required String query, int page = 1}) async {
    try {
      final result = await remoteDataSource.searchArticles(query, page);
      return Right(result);
    } catch (e) {
      if (e is ApiException) return Left(e);
      return Left(ApiException(e.toString()));
    }
  }

  @override
  Future<void> saveBookmark(Article article) async {
    await localDataSource.saveBookmark(ArticleModel.fromEntity(article));
  }

  @override
  Future<void> removeBookmark(Article article) async {
    await localDataSource.removeBookmark(ArticleModel.fromEntity(article));
  }

  @override
  List<Article> getBookmarks() {
    return localDataSource.getBookmarks();
  }

  @override
  bool isBookmarked(Article article) {
    return localDataSource.isBookmarked(ArticleModel.fromEntity(article));
  }
}
