import 'package:bloc/bloc.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/controller/invoice_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class InvoiceCubit extends Cubit<InvoiceState>{
  InvoiceCubit() : super(InvoiceInitialState());
  static InvoiceCubit get(context) => BlocProvider.of(context);

   postInvoice(
      {
        required String client_id,
        required String? parking_owner_id,
        required String? reservation_id,
      }
      )async {
    emit(AddInvoiceLoadingState());
     DioHelper.postData(
      url:  AppConstant.addInvoiceEndpoint,
      token: CacheHelper.getString('token'),
      data: {
        "client_id":client_id,
        "parking_owner_id":parking_owner_id,
        "reservation_id":reservation_id,
      },
    ).then((value){
      emit(AddInvoiceSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddInvoiceErrorState(e.toString()));
     });
  }

  List allInvoices = [];
  getInvoice(){
     emit(GetInvoiceLoadingState());
     DioHelper.getData(
         url: AppConstant.getInvoiceEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetInvoiceSuccessState());
       allInvoices = value.data['data'];
     }).catchError((e){
       emit(GetInvoiceErrorState(e.toString()));
     });
  }
}