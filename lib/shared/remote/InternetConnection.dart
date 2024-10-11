import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';




class InternetConnection{
  Future<bool> checkInternetConnection() async {
    bool isConnected = await InternetConnectionChecker().hasConnection;
    return isConnected!;
  }

  void networkToast(
      {
        required String ?Msg}
      ) {
    Fluttertoast.showToast(
      msg:   Msg!,
      backgroundColor: Colors.red.shade400,
    );
  }
  Column noInternetImage(){
    return Column(
      children: [
        Image.asset("assas/noInternetImage.gif")
      ],
    );
  }
}


