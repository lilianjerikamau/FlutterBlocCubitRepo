import 'dart:convert';
import 'package:http/http.dart' as http;

/// DATA LAYER
class ApiService {
  Future<List<String>> fetchPosts() async {
    final res = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as List;
      return data.map((e) => e['title'].toString()).toList();
    }

    throw Exception("API failed");
  }
}