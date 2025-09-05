
import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failure/failure.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signIn_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class SignInUseCase{

final AuthRepositoryInterFace _authRepository;

SignInUseCase(this._authRepository);


Future<Either<Failure,bool>>call(SignInRequest data) async{

  return await _authRepository.SignIn(data);
}
}