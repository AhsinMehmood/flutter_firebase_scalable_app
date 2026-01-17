import 'package:dartz/dartz.dart';
import 'package:flutter_firebase_scalable_app/core/error/failures.dart';
import 'package:flutter_firebase_scalable_app/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<Either<Failure, UserEntity>> signInWithGoogle();
  Future<Either<Failure, void>> signOut();
  Stream<UserEntity?> get user;
}
