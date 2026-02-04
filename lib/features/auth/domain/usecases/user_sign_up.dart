import 'package:blog_app/core/errors/failure.dart';
import 'package:blog_app/core/usecase/usecase.dart';

import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/entities/users.dart';

class UserSignUp implements UseCase<Users, SignUpParameters> {
  final AuthRepository authRepository;
  UserSignUp({required this.authRepository});
  @override
  Future<Either<Failure, Users>> call(SignUpParameters params) async {
    return await authRepository.signUpWithEmailAndPassword(
      email: params.email,
      name: params.name,
      password: params.password,
    );
  }
}

class SignUpParameters {
  final String email;
  final String password;
  final String name;
  SignUpParameters({
    required this.email,
    required this.password,
    required this.name,
  });
}
