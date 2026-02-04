part of 'app_user_cubit.dart';

@immutable
sealed class AppUserState {}

final class AppUserInitial extends AppUserState {}

final class AppUserLoggedIn extends AppUserState {
  final Users user;
  AppUserLoggedIn(this.user);
}

// core cannot depends on other features
// other feature can depend on core
