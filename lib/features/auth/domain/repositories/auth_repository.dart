
import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failure/failure.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signIn_request.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';

abstract class AuthRepositoryInterFace{
 Future<Either<Failure,bool>> SignIn(SignInRequest request);
 Future<Either<Failure,bool>> SignUp(SignupRequest request);



}