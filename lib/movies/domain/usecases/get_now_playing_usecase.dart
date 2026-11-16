import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/movies/domain/entities/movie.dart';
import 'package:movie_app/movies/domain/repositories/base_movie_repo.dart';

class GetNowPlayingUsecase {
  final BaseMovieRepo baseMovieRepo;
  GetNowPlayingUsecase(this.baseMovieRepo);
  Future<Either<Failure,List<Movie>>> excute () async{
    return await baseMovieRepo.getNowPlay();
  }
}