import 'package:bloc/bloc.dart';
import 'package:carbar/controller/salary_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class SalaryCubit extends Cubit<SalaryState>{
  SalaryCubit() : super(SalaryInitialState());
  static SalaryCubit get(context) => BlocProvider.of(context);

   postSalary(
      {
        required String employee_id,
        required String? count_days_working,
        required String? amount_day,
        required String? total_amount,
        required String? total_discount_amount,
        required String? total_amount_incentives,
        required String? social_security_amount,
        required String? amount_due,
        required String? amount_paid,
        required String? remaining_amount,
        required String? notes,
        required List<XFile>? attachments,
      })async {
    emit(AddSalaryLoadingState());
    FormData formData =FormData.fromMap({
      "employee_id":employee_id,
      "count_days_working":count_days_working,
      "amount_day":amount_day,
      "total_amount": total_amount, // count_days_working * amount_day (50 * 100 = 5000)
      "total_discount_amount": total_discount_amount,
      "total_amount_incentives": total_amount_incentives,
      "social_security_amount": social_security_amount,
      "amount_due": amount_due, // total_amount - (total_discount_amount + total_amount_incentives - social_security_amount) (5000 - (2000 + 3000 -1000))
      "amount_paid": amount_paid,
      "remaining_amount": remaining_amount ,// amount_due - amount_paid (5000 -2000),
      "notes": (notes != null)? notes :null,
      "attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,

    });
     DioHelper.postWithImageData(
      url:  AppConstant.addSalaryEndpoint,
      token: CacheHelper.getString('token'),
       formdata: formData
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