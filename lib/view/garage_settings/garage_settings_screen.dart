import 'dart:io';
import 'package:carbar/view/number_of_cars/number_of_cars_screen.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:carbar/controller/garage_cubit/cubit.dart';
import 'package:carbar/controller/garage_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class GarageSettingsScreen extends StatefulWidget {
  @override
  State<GarageSettingsScreen> createState() => _GarageSettingsScreenState();
}

class _GarageSettingsScreenState extends State<GarageSettingsScreen> {
  List garage = [
    {
      "title" : "نموذج رقم 1",
      "image" : "assets/image/garage_model_1.png"
    },{
      "title" : "نموذج رقم 2",
      "image" : "assets/image/garage_model_2.png"
    },{
      "title" : "نموذج رقم 3",
      "image" : "assets/image/garage_model_3.png"
    },{
      "title" : "نموذج رقم 4",
      "image" : "assets/image/garage_model_4.png"
    },{
      "title" : "نموذج رقم 5",
      "image" : "assets/image/garage_model_5.png"
    },{
      "title" : "نموذج رقم 6",
      "image" : "assets/image/garage_model_6.png"
    },{
      "title" : "نموذج رقم 7",
      "image" : "assets/image/garage_model_7.png"
    },
  ];
  String? title;
  var selectIndex;
  XFile? selectedImage;
  Future<XFile> _assetToFile(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/${assetPath.split('/').last}');
    await file.writeAsBytes(byteData.buffer.asUint8List());
    return XFile(file.path);
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=> GarageCubit(),
    child: BlocConsumer<GarageCubit, GarageState>(
      listener: (context, state){
        if(state is AddGarageSuccessState){
          Fluttertoast.showToast(
              msg: AppLocalizations.of(context)!.addGarageSettingSuccessful,
              backgroundColor: Colors.green.shade400);
        }
      },
      builder: (context, state){
        if(state is AddGarageLoadingState){
          return Scaffold(body: Center(child: CircularProgressIndicator(),),);
        }else{
         return Scaffold(
            appBar: AppBar(
              title: Text(AppLocalizations.of(context)!.garageShapeSettings, style: TextStyle(
                  color: ColorManager.textColor,
                  fontWeight: FontWeight.bold
              )),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.black),
              actions: [
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                      child: ListView.separated(
                          shrinkWrap: true,
                          reverse: false,
                          itemBuilder: (context, index)=> Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Colors.transparent,
                              border: Border.all(
                                color: (selectIndex == index) ? const Color(0xff011A51) : Colors.transparent,
                              )
                            ),
                            child: GestureDetector(
                              onTap: ()async{
                                title = garage[index]['title'];
                                selectedImage = await _assetToFile(
                                    garage[index]['image']!);
                                setState(() {
                                selectIndex = index;
                                });
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 8.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${garage[index]['title']}',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue[900],
                                      ),
                                    ),
                                    SizedBox(height: 8),
                                    Image.asset(
                                      '${garage[index]['image']}',
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          separatorBuilder: (context, index)=> SizedBox(height: 20,),
                          itemCount: garage.length
                      )
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: CustomButtonHome(
                          onPressed: () {
                            GarageCubit.get(context).postGarage(
                                name: title.toString(),
                                garage_shape: (selectedImage != null) ? [selectedImage!]: null,
                            );
                          },
                          title: AppLocalizations.of(context)!.save,
                          cancel: false,
                          textColor: ColorManager.white,
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: CustomButtonHome(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          title: AppLocalizations.of(context)!.cancel,
                          cancel: true,
                          textColor: ColorManager.textColor,
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
        }
      },
    ),
    );
  }
}
