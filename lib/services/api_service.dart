import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article_model.dart'; // Sesuaikan dengan path model Anda

class ApiService {
  static const String _url = 'https://api.spaceflightnewsapi.net/v4/articles/?limit=20';

  Future<List<ArticleModel>> fetchArticles() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'] ?? [];
      return results.map((json) => ArticleModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load space news');
    }
  }
}