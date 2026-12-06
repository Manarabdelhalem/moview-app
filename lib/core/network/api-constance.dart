

import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstance {

  static String get apiKey => dotenv.env['apiKey'] ?? '';
  
  static const String baseUrl = 'https://api.themoviedb.org/3';
  

  static String get getNowPlayingPath => "/movie/now_playing?api_key=$apiKey";
  static String get getPopularPath => '/movie/popular?api_key=$apiKey';
  static String get getTopRatedPath => '/movie/top_rated?api_key=$apiKey';
  
  static String getRecommendationPath(int id) => '$baseUrl/movie/$id/recommendations?api_key=$apiKey';
  static String getMovieDetailsPath(int id) => "$baseUrl/movie/$id?api_key=$apiKey";
  
  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500/';
  static String imageUrl(String path) => '$baseImageUrl$path';

  //TV
// https://api.themoviedb.org/3/tv/on_the_air
// https://api.themoviedb.org/3/tv/popular
  static String get getTvOnTheAirPath => "$baseUrl/tv/on_the_air?api_key=$apiKey";
  static String get getTvPopularPath => "$baseUrl/tv/popular?api_key=$apiKey";
  
  static String get getTvTopRatedPath => "$baseUrl/tv/top_rated?api_key=$apiKey";
  //staticString tvImageUrl(String path) => '$baseImageUrl$path';
}
