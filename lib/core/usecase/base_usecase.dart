import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:movie_app/core/error/failure.dart';

abstract class BaseUsecase<T,Parameter> {
 Future<Either<Failure,T>> call (Parameter parameter);

}
class Noparameter extends Equatable{
  const Noparameter();
  @override

  List<Object?> get props => [];

}