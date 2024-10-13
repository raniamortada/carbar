import 'package:bloc/bloc.dart';
import 'package:carbar/controller/employee_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class EmployeeCubit extends Cubit<EmployeeState>{
  EmployeeCubit() : super(EmployeeInitialState());
  static EmployeeCubit get(context) => BlocProvider.of(context);

  postEmployee(
      {
        required String parking_owner_id,
        required String job_number,
        required String full_name,
        required String national_number,
        required String phone,
        required String email,
        required String password,
        required String address,
        required String total_salary,
        required String daily_salary,
        required String number_working_days,
        required List<XFile>? employee_photo,
      }
      )async {
    emit(AddEmployeeLoadingState());
    FormData formData= FormData.fromMap({
      "parking_owner_id":parking_owner_id,
      "job_number":job_number,
      "full_name":full_name,
      "email" : email,
      "national_number":national_number,
      "phone":phone,
      "password":password,
      "client_address":address,
      "total_salary":total_salary,
      "daily_salary":daily_salary,
      "number_working_days":number_working_days,
      "employee_photo": employee_photo != null
          ? await Future.wait(employee_photo.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
    DioHelper.postWithImageData(
      url:  AppConstant.addEmployeeEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddEmployeeSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddEmployeeErrorState(e.toString()));
    });
  }

  List allEmployees = [];
  getEmployee(){
    emit(GetEmployeeLoadingState());
    DioHelper.getData(
        url: AppConstant.getEmployeeEndpoint,
        token: CacheHelper.getString('token')
    ).then((value){
      emit(GetEmployeeSuccessState());
      allEmployees = value.data['data'];
    }).catchError((e){
      emit(GetEmployeeErrorState(e.toString()));
    });
  }
}