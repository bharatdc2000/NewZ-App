import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:newsapp/commonwidgets/article_card.dart';
import 'package:newsapp/commonwidgets/error_widget.dart';
import 'package:newsapp/commonwidgets/loading_widget.dart';
import 'package:newsapp/provider/news_provider.dart';
import '../commonwidgets/appbar.dart';
import 'category_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  final List<String> categories = const [
    "general",
    "technology",
    "sports",
    "entertainment",
    "business",
    "health",
    "science",
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const CommonAppBar(title: "NewZ App"),
      body: Column(
        children: [
          Consumer(
            builder: (context, ref, _) {
              final generalNews = ref.watch(newsProvider("general"));

              return SizedBox(
                height: 200,
                width: double.infinity,
                child: generalNews.when(
                  skipLoadingOnRefresh: false,
                  data: (articles) {
                    final imageUrl = (articles.isNotEmpty &&
                            articles.first.imageUrl.isNotEmpty)
                        ? articles.first.imageUrl
                        : "https://via.placeholder.com/600x200.png?text=GENERAL";

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryScreen(category: "general"),
                          ),
                        );
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 6,
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: Colors.grey[300],
                                child: const Icon(Icons.broken_image, size: 40),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.black.withOpacity(0.6),
                                    Colors.transparent,
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                            ),
                            Center(
                              child: Text(
                                "GENERAL",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  loading: () => const Center(child: LoadingWidget()),
                  error: (err, stack) => ErrorDisplay(
                    message: err.toString(),
                    onRetry: () => ref.refresh(newsProvider("general")),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 12),

          // Grid for other categories
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: categories.length - 1,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final category = categories[index + 1];
                final newsAsync = ref.watch(newsProvider(category));

                return newsAsync.when(
                  skipLoadingOnRefresh: false,
                  data: (articles) {
                    final imageUrl = (articles.isNotEmpty &&
                            articles.first.imageUrl.isNotEmpty)
                        ? articles.first.imageUrl
                        : "https://via.placeholder.com/300.png?text=${category.toUpperCase()}";

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CategoryScreen(category: category),
                          ),
                        );
                      },
                      child: ArticleCard(
                        title: category.toUpperCase(),
                        description: '',
                        imageUrl: imageUrl,
                      ),
                    );
                  },
                  loading: () => const Center(child: LoadingWidget()),
                  error: (err, stack) => ErrorDisplay(
                    message: err.toString(),
                    onRetry: () => ref.refresh(newsProvider(category)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
