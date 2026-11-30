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

final sl = GetIt.instance;
class ServiceLocator {
  void init (){
    //Use Cases
    sl.registerLazySingleton(
      () => GetNowPlayingUsecase(sl())
    );
    sl.registerLazySingleton(
      ()=>GetPopularMoviesUsecase(sl()));
    sl.registerLazySingleton(
      ()=>GetTopRatedUseCase(sl()));
    sl.registerLazySingleton(()=>GetMovieDetailsUseCase(sl()));
    sl.registerLazySingleton(()=>GetRecommendationUseCase(sl()));

    //Repository
    sl.registerLazySingleton<BaseMovieRepo>(
      ()=>MovieRepository(sl())
    );
    //Data Source
    sl.registerLazySingleton<BaseRemoteDataSource>(
      ()=>MovieRemoteDataSource()
      );
      //Bloc
      sl.registerFactory(()=>MoviesBloc(sl(),sl(),sl()));
      sl.registerFactory(()=>MovieDetailsBloc(sl(),sl()));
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