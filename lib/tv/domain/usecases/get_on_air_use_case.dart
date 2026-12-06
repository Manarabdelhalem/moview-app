import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';
import 'package:movie_app/tv/domain/entities/tv.dart';
import 'package:movie_app/tv/domain/repositories/base_tv_repository.dart';

abstract class BaseTvUseCase extends Equatable{
Future<Either<Failure,List<Tv>>> call();
}

class GetOnAirUseCase extends BaseTvUseCase{
  final BaseTvRepository baseTvRepository;
  GetOnAirUseCase(this.baseTvRepository);
  @override
  Future<Either<Failure,List<Tv>>> call() {
    return baseTvRepository.getOnAir();
  }

  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();

}