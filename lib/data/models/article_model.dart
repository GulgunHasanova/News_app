// ignore_for_file: overridden_fields
import 'package:hive/hive.dart';
import '../../domain/entities/article.dart';

part 'article_model.g.dart';

@HiveType(typeId: 0)
class ArticleModel extends Article {
  @override
  @HiveField(0)
  final String title;

  @override
  @HiveField(1)
  final String? author;

  @override
  @HiveField(2)
  final String? description;

  @override
  @HiveField(3)
  final String? url;

  @override
  @HiveField(4)
  final String? urlToImage;

  @override
  @HiveField(5)
  final DateTime? publishedAt;

  @override
  @HiveField(6)
  final String? content;

  @override
  @HiveField(7)
  final String? sourceName;

  ArticleModel({
    required this.title,
    this.author,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
    this.sourceName,
  }) : super(
         title: title,
         author: author,
         description: description,
         url: url,
         urlToImage: urlToImage,
         publishedAt: publishedAt,
         content: content,
         sourceName: sourceName,
       );

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      title: json['title'] ?? 'No Title',
      author: json['author'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      publishedAt: json['publishedAt'] != null
          ? DateTime.tryParse(json['publishedAt'])
          : null,
      content: json['content'],
      sourceName: json['source']?['name'],
    );
  }

  factory ArticleModel.fromEntity(Article article) {
    return ArticleModel(
      title: article.title,
      author: article.author,
      description: article.description,
      url: article.url,
      urlToImage: article.urlToImage,
      publishedAt: article.publishedAt,
      content: article.content,
      sourceName: article.sourceName,
    );
  }
}
