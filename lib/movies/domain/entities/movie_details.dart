import 'package:equatable/equatable.dart';
import 'package:movie_app/movies/domain/entities/genres.dart';

class MovieDetails extends Equatable {
  final int id;
  final String title;
  final String? overview;
  final String backdropPath;
  final String releaseDate;
  final int? runtime;
  final double voteAverage;
  final List<Genres> genres;

  const MovieDetails({
    required this.id,
    required this.title,
    this.overview,
    required this.backdropPath,
    required this.genres,
    required this.releaseDate,
    required this.voteAverage,
     required this.runtime,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        overview,
        backdropPath,
        genres,
        releaseDate,
        voteAverage,
        runtime
      ];

}