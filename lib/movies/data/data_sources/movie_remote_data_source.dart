import 'package:dio/dio.dart';
import 'package:movie_app/core/constants/app_constants.dart';
import 'package:movie_app/core/network/error_message_model.dart';
import 'package:movie_app/movies/data/models/movie_model.dart';

class MovieRemoteDataSource {
  Future<List<MovieModel>> getNowPlayingMovies ()async{
    final response=await Dio().get("${AppConstants.baseUrl}//movie/now_playing");
  if(response.statusCode==200){
        return await List.from(response.data['results']).map(
          (e)=>MovieModel.fromjson(e)).toList();

  }
 else{
  return ErrorMessageModel.fromJson(response.data);

  }
  
  }
  
  }

