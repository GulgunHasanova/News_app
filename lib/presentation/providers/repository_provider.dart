import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../../core/network/network_provider.dart';
import '../../data/datasources/article_local_data_source.dart';
import '../../data/datasources/article_remote_data_source.dart';
import '../../data/models/article_model.dart';
import '../../data/repositories/article_repository_impl.dart';
import '../../domain/repositories/article_repository.dart';

final bookmarkBoxProvider = Provider<Box<ArticleModel>>((ref) {
  return Hive.box<ArticleModel>('bookmarks');
});

final articleLocalDataSourceProvider = Provider<ArticleLocalDataSource>((ref) {
  final box = ref.watch(bookmarkBoxProvider);
  return ArticleLocalDataSourceImpl(box);
});

final articleRemoteDataSourceProvider = Provider<ArticleRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return ArticleRemoteDataSourceImpl(dio);
});

final articleRepositoryProvider = Provider<ArticleRepository>((ref) {
  final remote = ref.watch(articleRemoteDataSourceProvider);
  final local = ref.watch(articleLocalDataSourceProvider);
  return ArticleRepositoryImpl(remoteDataSource: remote, localDataSource: local);
});
