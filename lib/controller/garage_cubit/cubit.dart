import 'package:bloc/bloc.dart';
import 'package:carbar/controller/garage_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class GarageCubit extends Cubit<GarageState>{
  GarageCubit() : super(GarageInitialState());
  static GarageCubit get(context) => BlocProvider.of(context);

  var garageId;
   postGarage(
      {
        required String name,
        required List<XFile>? garage_shape,
      }
      )async {
    emit(AddGarageLoadingState());
    FormData formData= FormData.fromMap({
      "name" : name,
      "garage_shape": garage_shape != null ? await Future.wait(
        garage_shape.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name),
        ).toList(),
      ) : null,
   });
     DioHelper.postWithImageData(
      url:  AppConstant.addGarageEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      garageId = value.data['data']['id'];
      emit(AddGarageSuccessState(garageId));
      print(value.data);
    }).catchError((e){
      emit(AddGarageErrorState(e.toString()));
     });
  }

  List allGarages = [];
  getGarage(){
     emit(GetGarageLoadingState());
     DioHelper.getData(
         url: AppConstant.getGarageEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetGarageSuccessState());
       allGarages = value.data['data'];
     }).catchError((e){
       emit(GetGarageErrorState(e.toString()));
     });
  }
}