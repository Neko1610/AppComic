import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/comic.dart';

class ComicService {
  Future<List<Comic>> fetchComics() async {
    final response = await http.get(
      Uri.parse('https://api.jikan.moe/v4/manga'),
    );

    final data = json.decode(response.body);

    return (data['data'] as List).map((item) {
      return Comic(
        title: item['title'],
        image: item['images']['jpg']['image_url'],
        pages: [ // fake pages (demo)
          item['images']['jpg']['image_url'],
        ],
      );
    }).toList();
  }
}