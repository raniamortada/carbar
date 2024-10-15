abstract class AuthState{}

class AuthInitialState extends AuthState{}

class LoginLoadingState extends AuthState{}
class LoginSuccessState extends AuthState{
  final token;
  LoginSuccessState(this.token);
}
class LoginErrorState extends AuthState{
  final error;
  LoginErrorState(this.error);
}
class RegisterLoadingState extends AuthState{}
class RegisterSuccessState extends AuthState{}
class RegisterErrorState extends AuthState{
  final error;
  RegisterErrorState(this.error);
}