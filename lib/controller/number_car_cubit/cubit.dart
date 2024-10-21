import 'package:bloc/bloc.dart';
import 'package:carbar/controller/employee_cubit/state.dart';
import 'package:carbar/controller/number_car_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class NumberCarCubit extends Cubit<NumberCarState>{
  NumberCarCubit() : super(NumberCarInitialState());
  static NumberCarCubit get(context) => BlocProvider.of(context);
  String? postNumberCarErrorMessage;
  postNumberCar(
      {
        required String company_id,
        required String garage_id,
        required String parking_number,
        required String long_car_park,
        required String width_car_park,
        required String long_parking,
        required String width_parking,
        required List<XFile>? attachments,
      }
      )async {
    emit(AddNumberCarLoadingState());
    FormData formData= FormData.fromMap({
      "company_id":company_id,
      "garage_id":garage_id,
      "parking_number":parking_number,
      "long_car_park" : long_car_park,
      "width_car_park":width_car_park,
      "long_parking":long_parking,
      "width_parking":width_parking,
      "attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
    DioHelper.postWithImageData(
      url:  AppConstant.addNumberCarEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddNumberCarSuccessState());
      print(value.data);
    }).catchError((error){
      if (error is DioError) {
        if (error.response != null) {
          postNumberCarErrorMessage = error.response?.data['message'] ?? 'Something went wrong';
        } else {
          postNumberCarErrorMessage = error.message!;
        }
      } else {
        postNumberCarErrorMessage = error.toString();
      }
      emit(AddNumberCarErrorState(error.toString()));
    });
  }

  List allNumberCars = [];
  getNumberCar(){
    emit(GetNumberCarLoadingState());
    DioHelper.getData(
        url: AppConstant.getNumberCarEndpoint,
        token: CacheHelper.getString('token')
    ).then((value){
      emit(GetNumberCarSuccessState());
      allNumberCars = value.data['data'];
    }).catchError((e){
      emit(GetNumberCarErrorState(e.toString()));
    });
  }
}