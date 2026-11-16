import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:movie_app/core/constants/app_constants.dart';
import 'package:movie_app/core/error/exceptions.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/core/network/error_message_model.dart';
import 'package:movie_app/movies/data/models/movie_model.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';

abstract class BaseRemoteDataSource {
Future<List<MovieModel>> getNowPlayingMovies ();
Future<List<MovieModel>> getTopRatedMoviews();
Future<List<MovieModel>> getPopularMoviews ();
}



class MovieRemoteDataSource extends BaseRemoteDataSource{
  @override
  Future<List<MovieModel>> getNowPlayingMovies ()async{
    final response=await Dio().get("${AppConstants.baseUrl}${AppConstants.getNowPlayingPath}");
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
   final response = await Dio().get("${AppConstants.baseUrl}${AppConstants.getPopularPath}");
   if(response.statusCode==200){
    return List.from(response.data["results"]).map(
      (e)=>MovieModel.fromjson(e)).toList();
   }
   else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
   }
  }

  @override
  Future<List<MovieModel>> getTopRatedMoviews() async{
  final response = await Dio().get("${AppConstants.baseUrl}${AppConstants.getTopRatedPath}");
  if(response.statusCode==200){
    return List.from(response.data['results']).map(
    (e)=>MovieModel.fromjson(e)).toList();
  }
  else{
    throw ServerException(ErrorMessageModel.fromJson(response.data));
  }
  
  }
  
  }

 
  

  @override
  Future<List<MovieModel>> getNowPlayingMovies() {
    // TODO: implement getNowPlayingMovies
    throw UnimplementedError();
  }

  @override
  Future<List<MovieModel>> getPopularMoviews() {
    // TODO: implement getPopularMoviews
    throw UnimplementedError();
  }

  @override
  Future<List<MovieModel>> getTopRatedMoviews() {
    // TODO: implement getTopRatedMoviews
    throw UnimplementedError();
  }


