import 'package:bloc/bloc.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/controller/company_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CompanyCubit extends Cubit<CompanyState>{
  CompanyCubit() : super(CompanyInitialState());
  static CompanyCubit get(context) => BlocProvider.of(context);

   postCompany({
        required String? full_name,
        required String? user_name,
        required String? email,
        required String? phone,
        required String? password,
        required String? commercial_register,
        required String? location,
        required String? address,
        required String? message,
        required String? facebook_url,
        required String? Instagram_url,
        required String? snap_chat_url,
        required String? twitter_url,
        required String? you_tube_url,
        required String? linkedIn_url,
        required String? role_name,
        required String? type_company_id,
        required List<XFile>? parking_logo,
        required List<XFile>? image,
      })async {
    emit(AddCompanyLoadingState());
    FormData formData= FormData.fromMap({
      "full_name":full_name,
      "user_name":user_name,
      "email":email,
      "phone":phone,
      "password":password,
      "country_id" : 1,
      "city_id" : 1,
      "location" : location,
      "address" : address,
      "message" : message,
      "commercial_register":commercial_register,
      "facebook_url":(facebook_url != null)? facebook_url: null,
      "Instagram_url":(Instagram_url != null)? Instagram_url: null,
      "snap_chat_url":(snap_chat_url != null)? snap_chat_url: null,
      "twitter_url":(twitter_url != null)? twitter_url: null,
      "you_tube_url":(you_tube_url != null)? you_tube_url: null,
      "linkedIn_url":(linkedIn_url != null)? linkedIn_url: null,
      "role_name":role_name,
      "type_company_id":type_company_id,
      "parking_logo": parking_logo != null
          ? await Future.wait(parking_logo.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
      "image": image != null
          ? await Future.wait(image.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
     DioHelper.postWithImageData(
      url:  AppConstant.addCompanyEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddCompanySuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddCompanyErrorState(e.toString()));
     });
  }

  List allCompanys = [];
  getCompany(){
     emit(GetCompanyLoadingState());
     DioHelper.getData(
         url: AppConstant.getCompanyEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetCompanySuccessState());
       allCompanys = value.data['data'];
     }).catchError((e){
       emit(GetCompanyErrorState(e.toString()));
     });
  }
  List allCompanyType = [];
  getCompanyType(){
     emit(GetCompanyTypeLoadingState());
     DioHelper.getData(
         url: AppConstant.getCompanyTypeEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetCompanyTypeSuccessState());
       allCompanyType = value.data['data'];
     }).catchError((e){
       emit(GetCompanyTypeErrorState(e.toString()));
     });
  }
}