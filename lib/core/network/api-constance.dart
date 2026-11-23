class ApiConstance {
    static const String apiKey = "4f3efb664e59d6998362ef7444f7728e";
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String getNowPlayingPath = "/movie/now_playing?api_key=$apiKey";

  static const String getPopularPath = '/movie/popular?api_key=$apiKey';
  static const String getTopRatedPath = '/movie/top_rated?api_key=$apiKey';
  static const String baseImageUrl = 'https://image.tmdb.org/t/p/w500/';
  static String imageUrl(String path) => '$baseImageUrl$path';
}