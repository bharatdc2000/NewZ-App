import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../model/article_model.dart';

class NewsService {
  static const String _apiKey = "8548d53139c243dd9da610209fc7d156";
  static const String _baseUrl = "https://newsapi.org/v2";

  Future<List<Article>> fetchNewsByCategory(String category,
      {String country = 'us'}) async {
    try {
      final url = Uri.parse(
          "$_baseUrl/top-headlines?country=us&category=$category&country=$country&apiKey=$_apiKey");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);

        if (body['articles'] != null && body['articles'] is List) {
          List articles = body['articles'];
          return articles.map((json) => Article.fromJson(json)).toList();
        } else {
          throw Exception("Invalid data format received from API.");
        }
      } else if (response.statusCode == 401) {
        throw Exception("Unauthorized request. Check your API key.");
      } else if (response.statusCode == 429) {
        throw Exception("You have made too many requests recently.");
      } else {
        throw Exception("Failed to load news. Status code: ${response.statusCode}");
      }
    } on SocketException {
      throw Exception("No Internet connection. Please check your network and try again.");
    } on FormatException {
      throw Exception("Invalid response format received from the server.");
    }
  }
}
