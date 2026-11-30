import 'package:movie_app/movies/data/models/genres_model.dart';
import 'package:movie_app/movies/domain/entities/genres.dart';
import 'package:movie_app/movies/domain/entities/movie_details.dart';

class MovieDetailsModel extends MovieDetails {
  MovieDetailsModel({
    required super.id,
    required super.title,
     super.overview,
    required super.backdropPath,
    required super.genres,
    required super.releaseDate,
    required super.voteAverage,
     required super.runtime,
  });
  // factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
  //   return MovieDetailsModel(
  //     id: json['id'],
  //     title: json['title'],
  //     overview: json['overview'] ?? 'No overview available',
  //     backdropPath: json['backdropPath'],

  //     //genres: List<Genres>.from(json['genres']) >=List<Map<String, dynamic>>,
  //     genres: (json['genres'] as List)
  //   .map((e) => GenresModel.fromJson(e))
  //   .toList(),
  //     releaseDate: json['releaseDate'],
  //     voteAverage: json['voteAverage'],
  //     runtime: json['runtime'] ?? 0,
  //   );
  // }
  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
  return MovieDetailsModel(
    id: json['id'],
    title: json['title'],
    overview: json['overview'] ?? 'No overview available',
    backdropPath: json['backdrop_path'],
    genres: (json['genres'] as List)
        .map((e) => GenresModel.fromJson(e))
        .toList(),
    releaseDate: json['release_date'],
    voteAverage: (json['vote_average'] as num).toDouble(),
    runtime: json['runtime'] ?? 0,
  );
}
}
