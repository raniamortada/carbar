import 'package:bloc/bloc.dart';
import 'package:carbar/controller/expense_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ExpenseCubit extends Cubit<ExpenseState>{
  ExpenseCubit() : super(ExpenseInitialState());
  static ExpenseCubit get(context) => BlocProvider.of(context);
  postExpenseType(
      {
        required String? name,
        required String? note
      }
      )async {
    emit(AddExpenseTypeLoadingState());
    DioHelper.postData(
      url:  AppConstant.addExpenseTypeEndpoint,
      token: CacheHelper.getString('token'),
      data: {
        "name": name,
        if(note != null) "description" : null
      },
    ).then((value){
      emit(AddExpenseTypeSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddExpenseTypeErrorState(e.toString()));
    });
  }

  List allExpenseTypes = [];
  getExpenseType(){
    emit(GetExpenseTypeLoadingState());
    DioHelper.getData(
        url: AppConstant.getExpenseTypeEndpoint,
        token: CacheHelper.getString('token'),
    ).then((value){
      emit(GetExpenseTypeSuccessState());
      allExpenseTypes = value.data['data'];
    }).catchError((e){
      emit(GetExpenseTypeErrorState(e.toString()));
    });
  }
  postExpense(
      {
        required String? name,
        required String? note,
        required String? remaining_amount,
        required String? type_expense_id,
        required String? item_name,
        required String? description,
        required String? total_amount,
        required String? amount_paid,
        required List<XFile>? attachments,
      }
      )async {
    emit(AddExpenseLoadingState());
    FormData formData= FormData.fromMap({
      "type_expense_id": type_expense_id,
      "name": name,
      "item_name": item_name,
      "description": description,
      "total_amount": total_amount,
      "amount_paid": amount_paid,
      "remaining_amount" : remaining_amount, // Total Amount - Amount Paid
      "notes": (note != null )? note : null,
      "attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
    DioHelper.postWithImageData(
      url:  AppConstant.addExpenseEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData
    ).then((value){
      emit(AddExpenseSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddExpenseErrorState(e.toString()));
    });
  }

  List allExpenses = [];
  getExpense(){
    emit(GetExpenseLoadingState());
    DioHelper.getData(
        url: AppConstant.getExpenseEndpoint,
        token: CacheHelper.getString('token')
    ).then((value){
      emit(GetExpenseSuccessState());
      allExpenses = value.data['data'];
    }).catchError((e){
      emit(GetExpenseErrorState(e.toString()));
    });
  }
}