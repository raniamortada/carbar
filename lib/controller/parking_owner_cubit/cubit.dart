import 'package:bloc/bloc.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/controller/parking_owner_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ParkingPowerCubit extends Cubit<ParkingPowerState>{
  ParkingPowerCubit() : super(ParkingPowerInitialState());
  static ParkingPowerCubit get(context) => BlocProvider.of(context);

   postParkingPower(
      {
        required String full_name,
        required String user_name,
        required String email,
        required String phone,
        required String password,
        required String commercial_register,
        required String country_id,
        required String city_id,
        required String lociton,
        required String address,
        required String message,
        required String about_us,
        required String role_name,
        required String facebook_url,
        required String Instagram_url,
        required String twitter_url,
        required String snap_chat_url,
        required String you_tube_url,
        required String linkedIn_url,
        required List<XFile>? parking_logo,
        required List<XFile>? image,
      }
      )async {
    emit(AddParkingPowerLoadingState());
    FormData formData= FormData.fromMap({
      "full_name":full_name,
      "user_name":user_name,
      "email":email,
      "phone":phone,
      "password":password,
      "commercial_register":commercial_register,
      "country_id":country_id,
      "city_id":city_id,
      "lociton":lociton,
      "address":address,
      "message":message,
      "about_us":about_us,
      "role_name":role_name,
      "country_id":country_id,
      "facebook_url":facebook_url,
      "Instagram_url":Instagram_url,
      "snap_chat_url":snap_chat_url,
      "twitter_url":twitter_url,
      "you_tube_url":you_tube_url,
      "linkedIn_url":linkedIn_url,
      "twitter_url":twitter_url,
      "parking_logo": parking_logo != null
          ? await Future.wait(parking_logo.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
     "image": image != null
          ? await Future.wait(image.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
     DioHelper.postWithImageData(
      url:  AppConstant.addParkingPowerEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddParkingPowerSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddParkingPowerErrorState(e.toString()));
     });
  }

  List allParkingPowers = [];
  getParkingPower(){
     emit(GetParkingPowerLoadingState());
     DioHelper.getData(
         url: AppConstant.getParkingPowerEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetParkingPowerSuccessState());
       allParkingPowers = value.data['data'];
     }).catchError((e){
       emit(GetParkingPowerErrorState(e.toString()));
     });
  }
}