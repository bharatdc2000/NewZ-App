import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/article_model.dart';
import '../services/news_service.dart';

final newsServiceProvider = Provider((ref) => NewsService());

final newsProvider = FutureProvider.family<List<Article>, String>((ref, category) async {
  final service = ref.watch(newsServiceProvider);
  return service.fetchNewsByCategory(category);
});
