import 'package:movie_app/tv/domain/entities/tv.dart';

class TvModel extends Tv {
  const TvModel({
    required super.id,
    required super.name,
    required super.posterPath,
    required super.backdropPath,
    required super.voteAverage,
    required super.voteCount,
     super.overview,
    required super.releaseDate,
  });
  factory TvModel.fromJson(Map<String, dynamic> json) {
    return TvModel(
      id: json['id'],
      name: json['name'],
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: json['vote_average'],
      voteCount: json['vote_count'],
      overview: json['overview'] ?? 'No overview available',
      releaseDate: json['release_date'] ?? 'No release date available',
    );
  }
}
