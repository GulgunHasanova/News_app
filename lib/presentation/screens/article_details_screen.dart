import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:share_plus/share_plus.dart';

import '../../domain/entities/article.dart';
import '../../core/utils/reading_time_calculator.dart';
import '../providers/font_size_provider.dart';
import '../providers/read_articles_provider.dart';
import '../providers/repository_provider.dart';
import 'webview_screen.dart';

class ArticleDetailsScreen extends ConsumerStatefulWidget {
  final Article article;

  const ArticleDetailsScreen({super.key, required this.article});

  @override
  ConsumerState<ArticleDetailsScreen> createState() => _ArticleDetailsScreenState();
}

class _ArticleDetailsScreenState extends ConsumerState<ArticleDetailsScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.article.url != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(readArticlesProvider.notifier).markAsRead(widget.article.url!);
      });
    }
  }

  void _shareArticle() {
    if (widget.article.url != null && widget.article.url!.isNotEmpty) {
      SharePlus.instance.share(ShareParams(text: '${widget.article.title}\n${widget.article.url}'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final timeStr = widget.article.publishedAt != null 
        ? timeago.format(widget.article.publishedAt!) 
        : 'Unknown time';
    final readTime = ReadingTimeCalculator.calculate(widget.article.content, widget.article.description);
    final fontSize = ref.watch(fontSizeProvider);
    
    final repository = ref.watch(articleRepositoryProvider);
    final isBookmarked = repository.isBookmarked(widget.article);

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.text_increase),
            onPressed: () => _showFontSizeBottomSheet(context, ref),
          ),
          IconButton(
            icon: Icon(isBookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () async {
              if (isBookmarked) {
                await repository.removeBookmark(widget.article);
              } else {
                await repository.saveBookmark(widget.article);
              }
              setState(() {}); 
            },
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _shareArticle,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.article.urlToImage != null && widget.article.urlToImage!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: widget.article.urlToImage!,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 250,
                  color: Colors.grey[300],
                  child: const Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 250,
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.article.title,
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.1),
                        child: Icon(Icons.person, color: theme.colorScheme.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.article.author ?? widget.article.sourceName ?? 'Unknown Author',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '$timeStr • $readTime',
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    widget.article.description ?? '',
                    style: TextStyle(
                      fontSize: fontSize.size,
                      height: 1.5,
                      color: theme.textTheme.bodyLarge?.color?.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.article.content ?? 'Full content is not available.',
                    style: TextStyle(
                      fontSize: fontSize.size,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  if (widget.article.url != null)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WebViewScreen(
                                url: widget.article.url!,
                                title: widget.article.sourceName ?? 'Article',
                              ),
                            ),
                          );
                        },
                        child: const Text('Read Full Article'),
                      ),
                    ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFontSizeBottomSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Text Size', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              ListTile(
                title: const Text('Small', style: TextStyle(fontSize: 14)),
                trailing: ref.watch(fontSizeProvider) == ArticleFontSize.small ? const Icon(Icons.check) : null,
                onTap: () {
                  ref.read(fontSizeProvider.notifier).update(ArticleFontSize.small);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Medium', style: TextStyle(fontSize: 16)),
                trailing: ref.watch(fontSizeProvider) == ArticleFontSize.medium ? const Icon(Icons.check) : null,
                onTap: () {
                  ref.read(fontSizeProvider.notifier).update(ArticleFontSize.medium);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Large', style: TextStyle(fontSize: 20)),
                trailing: ref.watch(fontSizeProvider) == ArticleFontSize.large ? const Icon(Icons.check) : null,
                onTap: () {
                  ref.read(fontSizeProvider.notifier).update(ArticleFontSize.large);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
