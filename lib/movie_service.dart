import 'dart:convert';
import 'package:http/http.dart' as http;

class Movie {
  final String title;
  final String image;
  final String synopsis;
  final String year;

  Movie({
    required this.title,
    required this.image,
    required this.synopsis,
    required this.year,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'] ?? '',
      image: json['images']?['jpg']?['image_url'] ?? '',
      synopsis: json['synopsis'] ?? '',
      year: json['year']?.toString() ?? 'Unknown',
    );
  }
}

class MovieService {
  static const String url =
      'https://api.jikan.moe/v4/top/anime';

  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      List data = jsonData['data'];
      return data.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load anime');
    }
  }
}
