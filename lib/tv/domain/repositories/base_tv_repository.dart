import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/tv/domain/entities/tv.dart';

abstract class BaseTvRepository {
  Future<Either<Failure,List<Tv>>> getOnAir();
  Future<Either<Failure,List<Tv>>> getPopularTv();
  Future<Either<Failure,List<Tv>>> getTopRatedTv();
}