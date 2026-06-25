import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../core/utils/reading_time_calculator.dart';
import '../../domain/entities/article.dart';
import '../providers/read_articles_provider.dart';
import '../screens/article_details_screen.dart';

class ArticleCard extends ConsumerWidget {
  final Article article;
  final bool isHorizontal;

  const ArticleCard({
    super.key,
    required this.article,
    this.isHorizontal = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final width = isHorizontal ? 300.0 : double.infinity;
    final timeStr = article.publishedAt != null 
        ? timeago.format(article.publishedAt!) 
        : 'Unknown time';
    final readTime = ReadingTimeCalculator.calculate(article.content, article.description);
    
    final readArticles = ref.watch(readArticlesProvider);
    final isRead = article.url != null && readArticles.contains(article.url);

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ArticleDetailsScreen(article: article),
          ),
        );
      },
      child: Opacity(
        opacity: isRead ? 0.6 : 1.0,
        child: Container(
          width: width,
          margin: EdgeInsets.only(
            right: isHorizontal ? 16 : 0,
            bottom: isHorizontal ? 0 : 16,
          ),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    child: article.urlToImage != null && article.urlToImage!.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: article.urlToImage!,
                            height: isHorizontal ? 140 : 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              height: isHorizontal ? 140 : 200,
                              color: Colors.grey[300],
                              child: const Center(child: CircularProgressIndicator()),
                            ),
                            errorWidget: (context, url, error) => _buildPlaceholderIcon(height: isHorizontal ? 140 : 200),
                          )
                        : _buildPlaceholderIcon(height: isHorizontal ? 140 : 200),
                  ),
                  if (isRead)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, color: Colors.white, size: 16),
                      ),
                    ),
                ],
              ),
              // Text Content
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      article.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            article.sourceName ?? 'Unknown Source',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$timeStr • $readTime',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholderIcon({double height = 200}) {
    return Container(
      height: height,
      width: double.infinity,
      color: Colors.grey[200],
      child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
    );
  }
}
