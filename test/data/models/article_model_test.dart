import 'package:flutter_test/flutter_test.dart';
import 'package:news/data/models/article_model.dart';

void main() {
  group('ArticleModel', () {
    test('fromJson creates a valid model', () {
      final json = {
        'title': 'Test Title',
        'author': 'John Doe',
        'description': 'Test description',
        'url': 'https://test.com',
        'urlToImage': 'https://test.com/image.png',
        'publishedAt': '2023-01-01T12:00:00Z',
        'content': 'Test content',
        'source': {'id': '1', 'name': 'Test Source'}
      };

      final model = ArticleModel.fromJson(json);

      expect(model.title, 'Test Title');
      expect(model.author, 'John Doe');
      expect(model.sourceName, 'Test Source');
      expect(model.publishedAt?.year, 2023);
    });
  });
}
