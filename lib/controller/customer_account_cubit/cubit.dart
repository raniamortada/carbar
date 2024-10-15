import 'package:bloc/bloc.dart';
import 'package:carbar/controller/customer_account_cubit/state.dart';
import 'package:carbar/controller/expense_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CustomerAccountCubit extends Cubit<CustomerAccountState>{
  CustomerAccountCubit() : super(CustomerAccountInitialState());
  static CustomerAccountCubit get(context) => BlocProvider.of(context);
  postCustomerAccount(
      {
        required String? item_name,
        required String? service_name,
        required String? item_notes,
        required String? price_item,
        required String? total_amount,
        required String? item_description,
        required String? amount_paid,
        required String? discount,
        required String? remaining_amount,
        required String? note,
        required List<XFile>? attachments,
      }
      )async {
    emit(AddCustomerAccountLoadingState());
    FormData formData= FormData.fromMap({
      "service_name": service_name,
      "item_name": item_name,
      "item_description": item_description,
      "price_item" : price_item,
      "item_notes": item_notes,
      "total_amount": total_amount,
      "amount_paid": amount_paid,
      "discount": discount,
      "remaining_amount" : remaining_amount,
      "notes": (note != null )? note : null,
      "attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
    DioHelper.postWithImageData(
        url:  AppConstant.addCustomerAccountEndpoint,
        token: CacheHelper.getString('token'),
        formdata: formData
    ).then((value){
      emit(AddCustomerAccountSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddCustomerAccountErrorState(e.toString()));
    });
  }

  List allCustomerAccounts = [];
  getCustomerAccount(){
    emit(GetCustomerAccountLoadingState());
    DioHelper.getData(
        url: AppConstant.getCustomerAccountEndpoint,
        token: CacheHelper.getString('token')
    ).then((value){
      emit(GetCustomerAccountSuccessState());
      allCustomerAccounts = value.data['data'];
    }).catchError((e){
      emit(GetCustomerAccountErrorState(e.toString()));
    });
  }
}