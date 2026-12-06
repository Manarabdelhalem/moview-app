import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/exceptions.dart';
import 'package:movie_app/core/network/api-constance.dart';
import 'package:movie_app/core/network/error_message_model.dart';
import 'package:movie_app/tv/data/models/tv_model.dart';

abstract class BaseRemoteTvDataSource extends Equatable{
 Future<List<TvModel>> getOnAir();
 Future<List<TvModel>> getTopRatedTv();
 Future<List<TvModel>> getPopularTv();

}
class TvRemoteDataSource extends BaseRemoteTvDataSource{
  //dio object
  @override
  Future<List<TvModel>> getOnAir() async{
    final response = await Dio().get('${ApiConstance.getTvOnTheAirPath}');
    if(response.statusCode == 200){
      return List.from(response.data['results']).map((json)=>TvModel.fromJson( json)).toList();
    }
    else{
      throw ServerException(ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<TvModel>> getPopularTv() async{
     final response = await Dio().get('${ApiConstance.getTvPopularPath}');
    if(response.statusCode == 200){
      return List.from(response.data['results']).map((json)=>TvModel.fromJson( json)).toList();
    }
    else{
      throw ServerException(ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  Future<List<TvModel>> getTopRatedTv() async{
     final response = await Dio().get('${ApiConstance.getTvTopRatedPath}');
    if(response.statusCode == 200){
      return List.from(response.data['results']).map((json)=>TvModel.fromJson( json)).toList();
    }
    else{
      throw ServerException(ErrorMessageModel.fromJson(response.data));
    }
  }

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();

}
