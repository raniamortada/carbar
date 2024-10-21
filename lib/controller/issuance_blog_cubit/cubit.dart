import 'package:bloc/bloc.dart';
import 'package:carbar/controller/issuance_blog_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class IssuanceCubit extends Cubit<IssuanceState>{
  IssuanceCubit() : super(IssuanceInitialState());
  static IssuanceCubit get(context) => BlocProvider.of(context);

   postIssuanceBlog(
      {
        required String company_id,
        required String? logging_date,
        required String? logout_date,
        required String? total_amount,
        required String? discount,
        required String? floor_number,
        required String? accounting_account_number,
      }
      ) {
    emit(AddIssuanceBlogLoadingState());
     DioHelper.postData(
      url: AppConstant.addIssuanceBlogEndpoint,
      token: CacheHelper.getString('token'),
      data: {
        "company_id": company_id,
        "logging_date": logging_date,
        "logout_date": logout_date,
        "total_amount": total_amount,
        "discount": discount,
        "floor_number": floor_number,
        "accounting_account_number": accounting_account_number
      },
    ).then((value){
      emit(AddIssuanceBlogSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddIssuanceBlogErrorState(e.toString()));
     });
  }

  List allIssuancesBlog = [];
  getIssuance(){
     emit(GetIssuanceBlogLoadingState());
     DioHelper.getData(
         url: AppConstant.getIssuanceBlogEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetIssuanceBlogSuccessState());
       allIssuancesBlog = value.data['data'];
     }).catchError((e){
       emit(GetIssuanceBlogErrorState(e.toString()));
     });
  }
}