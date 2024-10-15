import 'package:bloc/bloc.dart';
import 'package:carbar/controller/partner_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class PartnerCubit extends Cubit<PartnerState>{
  PartnerCubit() : super(PartnerInitialState());
  static PartnerCubit get(context) => BlocProvider.of(context);
   postPartner(
      {
        required String name,
        required String? email,
        required String? capital,
        required String? investment_amount,
        required String? investment_ratio,
        required String? phoneNumber,
        required List<XFile>? attachments,
        required List<XFile>? photo,
      }
      )async {
    emit(AddPartnerLoadingState());
    FormData formData= FormData.fromMap({
      if(capital != null) "capital": capital,
      if(name != null) "name": name,
      if(phoneNumber != null) "phone": phoneNumber,
      if(email != null)"email": email,
      if(investment_amount != null)"investment_amount": investment_amount,
      if(investment_ratio != null)"investment_ratio": investment_ratio,
      if(photo != null)"photo": photo,
      if(attachments != null)"attachments": attachments != null
          ? await Future.wait(attachments.map((file) async => await MultipartFile.fromFile(file.path, filename: file.name)).toList()) : null,
    });
     DioHelper.postWithImageData(
      url:  AppConstant.addPartnerEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddPartnerSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddPartnerErrorState(e.toString()));
     });
  }

  List allPartners = [];
  getPartner(){
     emit(GetPartnerLoadingState());
     DioHelper.getData(
         url: AppConstant.getPartnerEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetPartnerSuccessState());
       allPartners = value.data['data'];
     }).catchError((e){
       emit(GetPartnerErrorState(e.toString()));
     });
  }
}