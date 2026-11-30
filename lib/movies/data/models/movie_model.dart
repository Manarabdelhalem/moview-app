import 'dart:convert';

import 'package:movie_app/movies/domain/entities/movie.dart';

class MovieModel extends Movie {
const  MovieModel({
    required super.id,
    required super.title,
    required super.overview,
    required super.backdropPath,
    required super.genreIds,
    required super.releaseDate,
    required super.voteAverage,
  });

     factory MovieModel.fromjson(Map<String,dynamic> json){
      return MovieModel(
       id:json['id'],
       title: json['title'],
       overview: json['overview'],
       backdropPath: json['backdrop_path'],
       genreIds:List<int>.from(json['genre_ids']),
        releaseDate: json['release_date'],
       voteAverage: (json['vote_average']as num).toDouble(),
      );
  }
}
