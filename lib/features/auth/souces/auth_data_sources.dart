

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/network/end_points.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';

import '../domain/entity/signIn_request.dart';

abstract class AuthInterDataSources{

  Future<Response> SignIn(SignInRequest data);
  Future<Response> SignUp(SignupRequest data);


}

class RemoteAuthDataSources implements AuthInterDataSources{
  final Dio _dio ;

  RemoteAuthDataSources(this._dio);
  @override
  Future<Response> SignIn(SignInRequest data) {
return _dio.post(EndPoints.SigngIn, data: data.toJson());
  }

  @override
  Future<Response> SignUp(SignupRequest data) {
    return _dio.post(EndPoints.singUp, data: data.toJson());
  }
}