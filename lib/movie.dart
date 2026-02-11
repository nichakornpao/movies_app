class Movie {
  final String title;
  final String description;
  final String image;
  final String releaseDate;

  Movie({
    required this.title,
    required this.description,
    required this.image,
    required this.releaseDate,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['title'],
      description: json['description'],
      image: json['image'],
      releaseDate: json['release_date'],
    );
  }
}
