import 'package:bloc/bloc.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/shared/remote/dio.dart';
import 'package:carbar/utills/const.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ClientCubit extends Cubit<ClientState>{
  ClientCubit() : super(ClientInitialState());
  static ClientCubit get(context) => BlocProvider.of(context);

   postClient(
      {
        required String name,
        required String? email,
        required String? password,
        required String? address,
        required String? phoneNumber,
        required List<XFile>? image,
      }
      )async {
    emit(AddClientLoadingState());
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
      url:  AppConstant.addClientEndpoint,
      token: CacheHelper.getString('token'),
      formdata: formData,
    ).then((value){
      emit(AddClientSuccessState());
      print(value.data);
    }).catchError((e){
      emit(AddClientErrorState(e.toString()));
     });
  }

  List allClients = [];
  getClient(){
     emit(GetClientLoadingState());
     DioHelper.getData(
         url: AppConstant.getClientEndpoint,
         token: CacheHelper.getString('token')
     ).then((value){
       emit(GetClientSuccessState());
       allClients = value.data['data'];
     }).catchError((e){
       emit(GetClientErrorState(e.toString()));
     });
  }
}