import 'package:equatable/equatable.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String overview;
  final List<int> genreIds;
  final String backdropPath;
  final String releaseDate;
 final double voteAverage;
  

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.backdropPath,
    required this.genreIds,
    required this.releaseDate,
   required this.voteAverage,
  });

  

  @override
  // TODO: implement props
  List<Object?> get props => [id,title,overview,backdropPath,genreIds,releaseDate,voteAverage];
}