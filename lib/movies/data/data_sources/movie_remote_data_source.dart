import 'package:dio/dio.dart';
import 'package:movie_app/core/network/api-constance.dart';
import 'package:movie_app/core/error/exceptions.dart';
import 'package:movie_app/core/network/error_message_model.dart';
import 'package:movie_app/movies/data/models/movie_details_model.dart';
import 'package:movie_app/movies/data/models/movie_model.dart';
import 'package:movie_app/movies/data/models/recommendation_model.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_recommendation_use_case.dart';

abstract class BaseRemoteDataSource {
Future<List<MovieModel>> getNowPlayingMovies ();
Future<List<MovieModel>> getTopRatedMoviews();
Future<List<MovieModel>> getPopularMoviews ();
Future<MovieDetailsModel> getMovieDetails(MovieDetailsPrameter parameter);
Future<List<RecommendationModel>> getRecommendationMovies(RecommendationParameter parameter);
}



class MovieRemoteDataSource extends BaseRemoteDataSource{
  @override
  Future<List<MovieModel>> getNowPlayingMovies ()async{
    final response=await Dio().get("${ApiConstance.baseUrl}${ApiConstance.getNowPlayingPath}");
  // print (response.data.toString());
  if(response.statusCode==200){
        return  List.from(response.data['results']).map(
          (e)=>MovieModel.fromjson(e)).toList();

  }
 else{
   throw ServerException(ErrorMessageModel.fromJson(response.data));
  }}

  @override
  Future<List<MovieModel>> getPopularMoviews()async {
   final response = await Dio().get("${ApiConstance.baseUrl}${ApiConstance.getPopularPath}");
   if(response.statusCode==200){
    return List.from(response.data["results"]).map(
      (e)=>MovieModel.fromjson(e)).toList();
   }
   else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
   }
  }

  @override
  Future<MovieDetailsModel> getMovieDetails(MovieDetailsPrameter parameter)async {
   final response = await Dio().get(ApiConstance.getMovieDetailsPath(parameter.id));
   if(response.statusCode == 200){
    print(response.data.toString());
     return MovieDetailsModel.fromJson(response.data);
   }
   else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
    
   }
  }

  @override
  Future<List<MovieModel>> getTopRatedMoviews() async{
   
   final response = await Dio().get("${ApiConstance.baseUrl}${ApiConstance.getTopRatedPath}");
   if(response.statusCode == 200){
     return List.from(response.data['results']).map((e)=>MovieModel.fromjson(e)).toList();
     
   }
   else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
   }
  }
  Future<List<RecommendationModel>> getRecommendationMovies(RecommendationParameter parameter) async{
    final response = await Dio().get('${ApiConstance.getRecommendationPath(parameter.id)}');
   if(response.statusCode==200){
    return List.from(response.data['results']).map((j)=>RecommendationModel.fromJson(j)).toList(); 
   }
   else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
   }

  }

}


