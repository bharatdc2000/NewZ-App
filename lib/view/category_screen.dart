import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../commonwidgets/appbar.dart';
import '../provider/news_provider.dart';
import '../commonwidgets/loading_widget.dart';
import '../commonwidgets/error_widget.dart';
import '../commonwidgets/article_card.dart';
import 'article_screen.dart';

class CategoryScreen extends ConsumerWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final newsAsync = ref.watch(newsProvider(category));

    return Scaffold(
      appBar:CommonAppBar(title: category.toUpperCase()),
      body: newsAsync.when(
        skipLoadingOnRefresh: false,
        data: (articles) => ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: articles.length,
          itemBuilder: (context, index) {
            final article = articles[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ArticleScreen(article: article),
                  ),
                );
              },

              child:  ArticleCard(
                title: article.title,
                description: article.description,
                imageUrl: article.imageUrl,
              ),
            );
          },
        ),
        loading: () => const LoadingWidget(),
        error: (err, stack) => ErrorDisplay(
          message: err.toString(),
          onRetry: () => ref.refresh(newsProvider(category)),
        ),
      ),
    );
  }
}
