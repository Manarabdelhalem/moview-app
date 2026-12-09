import 'package:get_it/get_it.dart';
import 'package:movie_app/movies/data/data_sources/movie_remote_data_source.dart';
import 'package:movie_app/movies/data/repositories/movie_repository.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_movie_details_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_recommendation_use_case.dart';
import 'package:movie_app/movies/domain/usecases/get_top_rated_use_case.dart';
import 'package:movie_app/movies/presentation/controllers/movie_details_bloc.dart';
import 'package:movie_app/movies/presentation/controllers/movies_bloc.dart';
import 'package:movie_app/navigation/presentation/controller/navigation_bloc.dart';
import 'package:movie_app/tv/data/data_sources/tv_remote_data_source.dart';
import 'package:movie_app/tv/data/repositories/tv_repository.dart';
import 'package:movie_app/tv/domain/repositories/base_tv_repository.dart';
import 'package:movie_app/tv/domain/usecases/get_on_air_use_case.dart';
import 'package:movie_app/tv/domain/usecases/get_popular_tv_use_case.dart';
import 'package:movie_app/tv/domain/usecases/get_top_rated_tv_use_case.dart';
import 'package:movie_app/tv/presentation/controllers/tv_bloc.dart';

final sl = GetIt.instance;
class ServiceLocator {
  void init (){
    //Use Cases
    //Movies
    sl.registerLazySingleton(
      () => GetNowPlayingUsecase(sl())
    );
    sl.registerLazySingleton(
      ()=>GetPopularMoviesUsecase(sl()));
    sl.registerLazySingleton(
      ()=>GetTopRatedUseCase(sl()));
    sl.registerLazySingleton(()=>GetMovieDetailsUseCase(sl()));
    sl.registerLazySingleton(()=>GetRecommendationUseCase(sl()));
    //TV
    sl.registerLazySingleton(()=>GetOnAirUseCase(sl()));
    sl.registerLazySingleton(()=>GetPopularTvUseCase(sl()));
    sl.registerLazySingleton(()=>GetTopRatedTvUseCase(sl()));
    
    //Repository
    //Movies
    sl.registerLazySingleton<BaseMovieRepo>(
      ()=>MovieRepository(sl())
    );
    //TV
    sl.registerLazySingleton<BaseTvRepository>(
      ()=>TvRepository(sl())
    );
    //Data Source
    //Movies
    sl.registerLazySingleton<BaseRemoteDataSource>(
      ()=>MovieRemoteDataSource()
      );
    //TV
    sl.registerLazySingleton<BaseRemoteTvDataSource>(
      ()=>TvRemoteDataSource()
      );
      //Bloc
      //Movies
      sl.registerFactory(()=>MoviesBloc(sl(),sl(),sl()));
      sl.registerFactory(()=>MovieDetailsBloc(sl(),sl()));
      //TV
      sl.registerFactory(()=>TvBloc(sl(),sl(),sl()));
      //Nav
      sl.registerFactory(()=>NavigationBloc());
  }

}
//try to implement service locator without using get_it package
// class MyServiceLocator {
//  final  Map<Type,dynamic> _serviceLoactor ={};
//  void register<T>(T instance){
//     _serviceLoactor[T]= instance;
//   }
//   Type getO<T>(){
//     return _serviceLoactor[T];
//   }
// }