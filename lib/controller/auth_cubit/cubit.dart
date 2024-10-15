import 'package:bloc/bloc.dart';
import 'package:carbar/controller/auth_cubit/state.dart';
import 'package:carbar/model/login_model.dart';
import 'package:carbar/model/register_model.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState>{
  AuthCubit() : super(AuthInitialState());
  static AuthCubit get(context) => BlocProvider.of(context);

  RegisterModel? registerModel;
  register({name, email , password, phone, role}){
    emit(RegisterLoadingState());
    DioHelper.postData(
        url: AppConstant.registerEndpoint,
        data: {
          "name":name,
          "email":email,
          "password":password,
          "phone_number":phone,
          "role_name" : role
        }
    ).then((value){
      emit(RegisterSuccessState());
      registerModel = RegisterModel.fromJson(value.data);
      print(value.data);
    }).catchError((e){
      emit(RegisterErrorState(e.toString()));
    });
  }

  String? token;
  LoginModel? loginModel;
  login({email , password}){
    emit(LoginLoadingState());
    DioHelper.postData(
        url: AppConstant.loginEndpoint,
        data: {
          "email":email,
          "password":password,
        }
    ).then((value){
      token = value.data['token'];
      emit(LoginSuccessState(token));
      loginModel = LoginModel.fromJson(value.data);
      print(value.data);
    }).catchError((e){
      emit(LoginErrorState(e.toString()));
    });
  }
}