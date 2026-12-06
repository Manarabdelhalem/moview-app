import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/exceptions.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/tv/data/data_sources/tv_remote_data_source.dart';
import 'package:movie_app/tv/domain/entities/tv.dart';
import 'package:movie_app/tv/domain/repositories/base_tv_repository.dart';

class TvRepository extends BaseTvRepository {
  final BaseRemoteTvDataSource baseRemoteTvDataSource;
  TvRepository(this.baseRemoteTvDataSource);
  @override
  Future<Either<Failure, List<Tv>>> getOnAir() async{
    try{
          final result = await baseRemoteTvDataSource.getOnAir();
      return Right(result);
    }on ServerException catch(failure){
      return Left(ServerFailure(failure.errorMessageModel.status_message));
    }

  }

  @override
  Future<Either<Failure, List<Tv>>> getPopularTv() async{
    try{
      final result = await baseRemoteTvDataSource.getPopularTv();
      return Right(result);
    }on ServerException catch(failure){
      return Left(ServerFailure(failure.errorMessageModel.status_message));
    }
    
  }

  @override
  Future<Either<Failure, List<Tv>>> getTopRatedTv() async {
    try{
      final result = await baseRemoteTvDataSource.getTopRatedTv();
      return Right(result);
    }on ServerException catch(failure){
      return Left(ServerFailure(failure.errorMessageModel.status_message));
    }
  }

}