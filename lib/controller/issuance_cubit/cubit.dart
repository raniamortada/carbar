import 'package:bloc/bloc.dart';
import 'package:carbar/controller/issuance_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class IssuanceCubit extends Cubit<IssuanceState>{
  IssuanceCubit() : super(IssuanceInitialState());
  static IssuanceCubit get(context) => BlocProvider.of(context);

   postIssuance(
      {
        required String name,
        required String? email,
        required String? password,
        required String? address,
        required String? phoneNumber,
        required List<XFile>? image,
      }
      )async {
    emit(AddIssuanceLoadingState());
    FormData formData= FormData.fromMap({
      "name":name,
      "email":email,
      "password":password,
      "phone_number":phoneNumber,
      "country_id":1,
      "city_id":1,
      "client_address":address,
      "client_photo": image != null
          ? await Future.wait(image.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
     DioHelper.postWithImageData(
      url: "",
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddIssuanceSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddIssuanceErrorState(e.toString()));
     });
  }

  List allIssuances = [];
  getIssuance(){
     emit(GetIssuanceLoadingState());
     DioHelper.getData(
         url: "",
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetIssuanceSuccessState());
       allIssuances = value.data['data'];
     }).catchError((e){
       emit(GetIssuanceErrorState(e.toString()));
     });
  }
}