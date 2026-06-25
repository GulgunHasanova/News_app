import 'package:dio/dio.dart';
import '../../core/network/api_exception.dart';
import '../models/article_model.dart';

abstract class ArticleRemoteDataSource {
  Future<List<ArticleModel>> getTopHeadlines(String country);
  Future<List<ArticleModel>> getCategoryNews(String category);
  Future<List<ArticleModel>> searchArticles(String query, int page);
}

class ArticleRemoteDataSourceImpl implements ArticleRemoteDataSource {
  final Dio dio;

  ArticleRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ArticleModel>> getTopHeadlines(String country) async {
    try {
      final response = await dio.get('/top-headlines', queryParameters: {
        'country': country,
      });
      final List results = response.data['articles'];
      return results.map((e) => ArticleModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<List<ArticleModel>> getCategoryNews(String category) async {
    try {
      final response = await dio.get('/top-headlines', queryParameters: {
        'category': category,
        'country': 'us', // Defaulting to US for categories
      });
      final List results = response.data['articles'];
      return results.map((e) => ArticleModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }

  @override
  Future<List<ArticleModel>> searchArticles(String query, int page) async {
    try {
      final response = await dio.get('/everything', queryParameters: {
        'q': query,
        'page': page,
        'pageSize': 20,
      });
      final List results = response.data['articles'];
      return results.map((e) => ArticleModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
