import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:ecommerce_app/core/failure/server_failure.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signIn_request.dart';
import 'package:ecommerce_app/features/auth/domain/entity/signup_request.dart';
import 'package:ecommerce_app/features/auth/domain/usecases/signin_use_case.dart';
import 'package:meta/meta.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<SignInEvent>((_signIn));
  }
    late SignInUseCase signInUseCase;
    FutureOr<void> _signIn( SignInEvent event,Emitter<AuthState>emit) async {
    emit(AuthLoading());
    final result = await signInUseCase(event.data);

    return result.fold(
      (success) => emit(AuthSuccess()),

      (fail) {
        var erorr = fail as ServerFailure;
        emit(AuthFailed(erorr.message ?? "Somting went wrong"));
      }
      );
    }
  }

