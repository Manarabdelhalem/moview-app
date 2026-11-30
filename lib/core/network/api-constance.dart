class ApiConstance {
    static const String apiKey = "4f3efb664e59d6998362ef7444f7728e";
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String getNowPlayingPath = "/movie/now_playing?api_key=$apiKey";

  static const String getPopularPath = '/movie/popular?api_key=$apiKey';
  
  static const String getTopRatedPath = '/movie/top_rated?api_key=$apiKey';
  static String getRecommendationPath(int id) => '$baseUrl/movie/$id/recommendations?api_key=$apiKey';
  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500/';
  static String imageUrl(String path) => '$baseImageUrl$path';
  //https://api.themoviedb.org/3/movie/548?api_key=4f3efb664e59d6998362ef7444f7728e
  static String getMovieDetailsPath (int id)=>"$baseUrl/movie/$id?api_key=$apiKey";
  
}

// class ApiConstance {
//   static const String baseUrl = "https://api.themoviedb.org/3";
//   // Pass your own TMDB key at build time:
//   // flutter run --dart-define=TMDB_API_KEY=<your_key>
//   static const String apiKey = String.fromEnvironment('TMDB_API_KEY');

//   static const String nowPlayingMoviesPath =
//       "$baseUrl/movie/now_playing?api_key=$apiKey";
//   static const String popularMoviesPath =
//       "$baseUrl/movie/popular?api_key=$apiKey";
//   static const String topRatedMoviesPath =
//       "$baseUrl/movie/top_rated?api_key=$apiKey";

//   static String movieDetailsPath(int movieId) =>
//       "$baseUrl/movie/$movieId?api_key=$apiKey";

//   static String recommendationPath(int movieId) =>
//       "$baseUrl/movie/$movieId/recommendations?api_key=$apiKey";

//   static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500';

//   static String imageUrl(String path) => '$baseImageUrl$path';
// }