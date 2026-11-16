import 'package:movie_app/core/network/error_message_model.dart';
//what happen if i remove the Exception and let the class just extend the abstruct failure class i did?
// //there will be couple of errors because the exception class
// is used in the data source layer to throw an exception when the server returns an error 
//response. If you remove the Exception and let the class just extend the abstract Failure class, 
//it will not be recognized as an exception and will cause errors in the code that expects an exception to be thrown.


class ServerException implements Exception{ 
 const ServerException(this.errorMessageModel);
 final ErrorMessageModel errorMessageModel;

}

class LocalDatabaseException implements Exception{
  final String message;
  LocalDatabaseException(this.message);
}