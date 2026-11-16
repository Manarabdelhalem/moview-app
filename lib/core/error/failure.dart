import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable{
  final String errorMessage;
  Failure(this.errorMessage);
}

class ServerFailure extends Failure{
  ServerFailure(super.errorMessage);
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];

}
class DatabaseFailure extends Failure{
  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
  DatabaseFailure(super.errorMessage);

}