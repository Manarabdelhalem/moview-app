import 'package:get_it/get_it.dart';
import 'package:movie_app/movies/data/data_sources/movie_remote_data_source.dart';
import 'package:movie_app/movies/data/repositories/movie_repository.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_popular_movies_usecase.dart';
import 'package:movie_app/movies/domain/usecases/get_top_rated_use_case.dart';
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
  }

}