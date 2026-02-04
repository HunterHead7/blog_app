import 'package:blog_app/core/errors/failure.dart';

import 'package:fpdart/fpdart.dart';

import '../../../../core/entities/users.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, Users>> signUpWithEmailAndPassword({
    required String email,
    required String name,
    required String password,
  });

  Future<Either<Failure, Users>> logInWithEmailAndPassword({
    required String password,
    required String email,
  });

  Future<Either<Failure, Users>> currentUser();
}
