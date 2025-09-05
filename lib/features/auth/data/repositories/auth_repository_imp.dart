
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/enum/response_status.dart';
import 'package:ecommerce_app/core/failure/failure.dart';
import 'package:ecommerce_app/core/failure/server_failure.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecommerce_app/features/auth/souces/auth_data_sources.dart';

import '../../domain/entity/signIn_request.dart';

class AuthRepositoryImp implements AuthRepositoryInterFace{
  final AuthInterDataSources _authInterDataSources;

  AuthRepositoryImp(this._authInterDataSources);



  @override
  Future<Either<Failure,bool>> SignUp(SignupRequest data) async{
 try {
final response = await _authInterDataSources.SignUp(data);
if(response.statusCode == 201 && response.data['message'] ==ResponseStatus.success){
  return Right(true);
 }else{
  return Left(ServerFailure(statusCode:  response.statusCode.toString(),message:  response.data['message'] ));
}

 } on DioException catch (dioException ) {
   return Left(ServerFailure(statusCode:  dioException.response?.statusCode.toString(), message:  dioException.response?.data['message']?? 'Server Error' ));
 }
  }

  @override
  Future<Either<Failure, bool>>SignIn(SignInRequest data) async{
    try {
      final response = await _authInterDataSources.SignIn(data);
      if(response.statusCode == 201&& response.data['message'] ==ResponseStatus.success){
        return Right(true);
      }else{
        return Left(ServerFailure(statusCode:  response.statusCode.toString(),message:  response.data['message'] ));
      }

    } on DioException catch (dioException ) {
      return Left(ServerFailure(statusCode:  dioException.response?.statusCode.toString(), message:  dioException.response?.data['message']?? 'Server Error' ));
    }
  }



}