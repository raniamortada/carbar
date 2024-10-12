import 'package:bloc/bloc.dart';
import 'package:carbar/controller/garage_cubit/state.dart';
import 'package:carbar/controller/reservation_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ReservationCubit extends Cubit<ReservationState>{
  ReservationCubit() : super(ReservationInitialState());
  static ReservationCubit get(context) => BlocProvider.of(context);

   postReservation(
      {
        required String parking_owner_id,
        required String client_id,
        required String name,
        required String place_area,
        required String number_subscription_days,
        required String price,
        required String start_date,
        required String end_date,
        required String type_subscription,
        required bool status,
      }
      )async {
    emit(AddReservationLoadingState());
     DioHelper.postData(
      url:  AppConstant.addReservationEndpoint,
      token: CacheHelper.getString('token'),
      data: {
        "parking_owner_id":parking_owner_id,
        "client_id":client_id,
        "place_area":place_area,
        "number_subscription_days":number_subscription_days,
        "price":price,
        "start_date":start_date,
        "end_date":end_date,
        "type_subscription":type_subscription,
        "status":status,
      },
    ).then((value){
      emit(AddReservationSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddReservationErrorState(e.toString()));
     });
  }

  List allReservations = [];
  getReservation(){
     emit(GetReservationLoadingState());
     DioHelper.getData(
         url: AppConstant.getReservationEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetReservationSuccessState());
       allReservations = value.data['data'];
     }).catchError((e){
       emit(GetReservationErrorState(e.toString()));
     });
  }
}