import 'package:flutter/material.dart';
import 'package:movie_app/movies/data/data_sources/movie_remote_data_source.dart';
import 'package:movie_app/movies/data/repositories/movie_repository.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_usecase.dart';

class MovieScreen extends StatefulWidget {
 const  MovieScreen({super.key});
  
  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  List<Movie> movies=[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
  @override
  void initState() {
   
    super.initState();
    _getData();
  }
  _getData()async{
    BaseRemoteDataSource baseRemoteDataSource=MovieRemoteDataSource();
    BaseMovieRepo baseMovieRepo=MovieRepository(baseRemoteDataSource);
 final result= await GetNowPlayingUsecase(baseMovieRepo).excute();
 print(result);
 result.fold((l)=> null, (r){
movies = r;
 });

  }
}