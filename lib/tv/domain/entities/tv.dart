import 'package:equatable/equatable.dart';

class Tv extends Equatable {
  final int id;
  final String name;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final int voteCount;
  final String? overview;
  final String? releaseDate;

  const Tv({
    required this.id,
    required this.name,
     this.posterPath,
     this.backdropPath,
    required this.voteAverage,
    required this.voteCount,
     this.overview,
    required this.releaseDate,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        posterPath,
        backdropPath,
        voteAverage,
        voteCount,
        overview,
        releaseDate,
      ];
}