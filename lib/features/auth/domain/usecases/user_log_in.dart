import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';

import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/entities/users.dart';

class UserLogIn implements UseCase<Users, LogInParameters> {
  final AuthRepository authRepository;
  UserLogIn({required this.authRepository});

  @override
  Future<Either<Failure, Users>> call(LogInParameters params) async {
    return await authRepository.logInWithEmailAndPassword(
      password: params.password,
      email: params.email,
    );
  }
}

class LogInParameters {
  final String email;
  final String password;

  LogInParameters({required this.email, required this.password});
}
