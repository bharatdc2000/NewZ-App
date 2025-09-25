import 'package:flutter/material.dart';
import '../commonwidgets/appbar.dart';
import '../model/article_model.dart';

class ArticleScreen extends StatelessWidget {
  final Article article;
  const ArticleScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: "NewZ App"),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (article.imageUrl.isNotEmpty)
                SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: Image.network(
                    article.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),

              const SizedBox(height: 10),
              Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(article.description),
              const SizedBox(height: 20),
              Text(article.content),
            ],
          ),
        ),
      ),
    );
  }
}
