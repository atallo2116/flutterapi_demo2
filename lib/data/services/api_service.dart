import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/utils/logger.dart';
import '../models/post.dart';

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<Post>> fetchPosts() async {
    final url = Uri.parse('$baseUrl/posts');
    Logger.info('Fetching posts from $url');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      Logger.info('Data fetched successfully');
      final List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Post.fromJson(data)).toList();
    } else {
      Logger.error('Failed to load posts: ${response.statusCode}');
      throw Exception('Failed to load posts');
    }
  }
}
