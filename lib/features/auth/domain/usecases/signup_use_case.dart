
import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/failure/failure.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';
import 'package:ecommerce_app/features/auth/domain/repositories/auth_repository.dart';

class SignUpUsecase{
final AuthRepositoryInterFace _authRepository;

SignUpUsecase(this._authRepository);
Future<Either<Failure,bool>> call(SignupRequest data) async {
  return await _authRepository.SignUp(data);
}

}