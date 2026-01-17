import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/core/usecase/usecase.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/repositories/auth_repository.dart';

class SignInWithEmailUseCase
    implements UseCase<UserEntity, SignInWithEmailParams> {
  final AuthRepository repository;

  SignInWithEmailUseCase(this.repository);

  @override
  Future<Either<Failure, UserEntity>> call(SignInWithEmailParams params) async {
    return await repository.signInWithEmailAndPassword(
      params.email,
      params.password,
    );
  }
}

class SignInWithEmailParams {
  final String email;
  final String password;

  SignInWithEmailParams({required this.email, required this.password});
}
