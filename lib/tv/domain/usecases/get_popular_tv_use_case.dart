import 'package:dartz/dartz.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/tv/domain/entities/tv.dart';
import 'package:movie_app/tv/domain/repositories/base_tv_repository.dart';
import 'package:movie_app/tv/domain/usecases/get_on_air_use_case.dart';

class GetPopularTvUseCase extends BaseTvUseCase {
  final BaseTvRepository baseTvRepository;
  GetPopularTvUseCase(this.baseTvRepository);
  @override
  Future<Either<Failure,List<Tv>>> call() {
    return baseTvRepository.getPopularTv();
  }

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}