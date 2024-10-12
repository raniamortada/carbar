import 'package:bloc/bloc.dart';
import 'package:carbar/controller/parking_setting_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ParkingSettingCubit extends Cubit<ParkingSettingState>{
  ParkingSettingCubit() : super(ParkingSettingInitialState());
  static ParkingSettingCubit get(context) => BlocProvider.of(context);

   postParkingSetting(
      {
        required String parking_owner_id,
        required String garage_id,
        required String parking_number,
        required String long_car_park,
        required String width_car_park,
        required String long_parking,
        required String width_parking,
        required List<XFile>? attachments,
      }
      )async {
    emit(AddParkingSettingLoadingState());
    FormData formData= FormData.fromMap({
      "parking_owner_id":parking_owner_id,
      "garage_id":garage_id,
      "parking_number":parking_number,
      "long_car_park":long_car_park,
      "width_car_park":width_car_park,
      "long_parking":long_parking,
      "width_parking":width_parking,
    "attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
     DioHelper.postWithImageData(
      url:  AppConstant.addParkingSettingEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddParkingSettingSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddParkingSettingErrorState(e.toString()));
     });
  }

  List allParkingSettings = [];
  getParkingSetting(){
     emit(GetParkingSettingLoadingState());
     DioHelper.getData(
         url: AppConstant.getParkingSettingEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetParkingSettingSuccessState());
       allParkingSettings = value.data['data'];
     }).catchError((e){
       emit(GetParkingSettingErrorState(e.toString()));
     });
  }
}