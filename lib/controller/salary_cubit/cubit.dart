import 'package:bloc/bloc.dart';
import 'package:carbar/controller/salary_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SalaryCubit extends Cubit<SalaryState>{
  SalaryCubit() : super(SalaryInitialState());
  static SalaryCubit get(context) => BlocProvider.of(context);

   postSalary(
      {
        required String opponent,
        required String? salary,
        required String? status,
      })async {
    emit(AddSalaryLoadingState());
     DioHelper.postData(
      url:  AppConstant.addSalaryEndpoint,
      token: CacheHelper.getString('token'),
       data: {
         "opponent":opponent,
         "salary":salary,
         "status":status
       }
    ).then((value){
      emit(AddSalarySuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddSalaryErrorState(e.toString()));
     });
  }

  List allSalary = [];
  getSalary(){
     emit(GetSalaryLoadingState());
     DioHelper.getData(
         url: AppConstant.getSalaryEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetSalarySuccessState());
       allSalary = value.data['data'];
     }).catchError((e){
       emit(GetSalaryErrorState(e.toString()));
     });
  }
}