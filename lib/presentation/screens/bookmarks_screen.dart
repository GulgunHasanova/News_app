import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../providers/repository_provider.dart';
import '../widgets/article_card.dart';

class BookmarksScreen extends ConsumerWidget {
  const BookmarksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarkBox = ref.watch(bookmarkBoxProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ValueListenableBuilder(
        valueListenable: bookmarkBox.listenable(),
        builder: (context, box, _) {
          final articles = box.values.toList().cast<dynamic>(); 
          if (articles.isEmpty) {
            return const Center(
              child: Text('No bookmarks yet. Save some articles!'),
            );
          }
          
          final reversedArticles = articles.reversed.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: reversedArticles.length,
            itemBuilder: (context, index) {
              return ArticleCard(article: reversedArticles[index]);
            },
          );
        },
      ),
    );
  }
}
