import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import '../../utills/components.dart';
import '../../utills/colors.dart';
import 'package:carbar/controller/company_cubit/cubit.dart';
import 'package:carbar/controller/company_cubit/state.dart';
import 'package:carbar/controller/number_car_cubit/cubit.dart';
import 'package:carbar/controller/number_car_cubit/state.dart';

class NumberOfCarsScreen extends StatefulWidget {
  final garageId;
  final garageShape;

  NumberOfCarsScreen({this.garageId, this.garageShape});

  @override
  State<NumberOfCarsScreen> createState() => _NumberOfCarsScreenState();
}

class _NumberOfCarsScreenState extends State<NumberOfCarsScreen> {
  final garageShapeController = TextEditingController();
  final numberOfCarsController = TextEditingController();
  final parkingWidthController = TextEditingController();
  final parkingLengthController = TextEditingController();
  final carWidthController = TextEditingController();
  final carLengthController = TextEditingController();
  String? selectCompany;
  final picker = ImagePicker();
  XFile? XImageFileAttachment;
  File? attachmentImage;
  List listAttachmentImage = [];
  List<XFile> listXAttachmentImage = [];

  Future<void> getProfileImageByCam({image1, image2, list, list2, one}) async {
    XFile? imageFileProfile = await picker.pickImage(source: ImageSource.camera);
    if (imageFileProfile == null) return;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if (one == false) list.add({"image": image2, "view": image1});
      if (one == false) list2.add(image2);
    });
  }

  Future<void> getProfileImageByGallery({image1, image2, list, list2, one}) async {
    XFile? imageFileProfile = await picker.pickImage(source: ImageSource.gallery);
    if (imageFileProfile == null) return null;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if (one == false) list.add({"image": image2, "view": image1});
      if (one == false) list2.add(image2);
    });
  }

  @override
  void dispose() {
    garageShapeController.dispose();
    numberOfCarsController.dispose();
    parkingWidthController.dispose();
    parkingLengthController.dispose();
    carWidthController.dispose();
    carLengthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    garageShapeController.text = widget.garageShape;
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => NumberCarCubit()),
        BlocProvider(create: (context) => CompanyCubit()..getCompany()),
      ],
      child: BlocConsumer<NumberCarCubit, NumberCarState>(
        listener: (context, state) {
          if (state is AddNumberCarSuccessState) {
            Fluttertoast.showToast(
              msg: AppLocalizations.of(context)!.addParkingSettingSuccessfully,
              backgroundColor: Colors.green.shade400,
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  buildHeader(title: AppLocalizations.of(context)!.numberOfCars),
                  BlocConsumer<CompanyCubit, CompanyState>(
                    listener: (context, state) {},
                    builder: (context, state) {
                      return buildDropdownButton(
                        onChange: (value) {
                          setState(() {
                            selectCompany = value;
                          });
                        },
                        hint: AppLocalizations.of(context)!.companyName,
                        item: CompanyCubit.get(context).allCompanys.map((value) {
                          return DropdownMenuItem(
                            value: value['id'].toString(),
                            child: Text(
                              value['full_name'],
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                color: Color(0xff000000).withOpacity(0.74),
                              ),
                            ),
                          );
                        }).toList(),
                        value: selectCompany,
                      );
                    },
                  ),
                  SizedBox(height: 12),
                  buildTextField(AppLocalizations.of(context)!.selectGarageShape, garageShapeController),
                  SizedBox(height: 10),
                  buildTextField(AppLocalizations.of(context)!.numberOfCarsInGarage, numberOfCarsController),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: buildTextField(AppLocalizations.of(context)!.carParkLength, carLengthController)),
                      SizedBox(width: 10),
                      Expanded(child: buildTextField(AppLocalizations.of(context)!.carParkWidth, carWidthController)),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: buildTextField(AppLocalizations.of(context)!.garageLength, parkingLengthController)),
                      SizedBox(width: 10),
                      Expanded(child: buildTextField(AppLocalizations.of(context)!.garageWidth, parkingWidthController)),
                    ],
                  ),
                  SizedBox(height: 10),
                  ButtonId(
                    onPressed: () async {
                      await getImage(
                        image1: attachmentImage,
                        image2: XImageFileAttachment,
                        list2: listXAttachmentImage,
                        one: false,
                        list: listAttachmentImage,
                      );
                    },
                    title: AppLocalizations.of(context)!.addAttachment,
                  ),
                  SizedBox(height: 20),
                  GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: listAttachmentImage.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4),
                    itemBuilder: (c, i) {
                      return buildCustomContainer(file: listAttachmentImage[i]['view']);
                    },
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: CustomButtonHome(
                          cancel: false,
                          onPressed: () {
                            NumberCarCubit.get(context).postNumberCar(
                              company_id: selectCompany.toString(),
                              garage_id: widget.garageId,
                              parking_number: numberOfCarsController.text,
                              long_car_park: carLengthController.text,
                              width_car_park: carWidthController.text,
                              long_parking: parkingLengthController.text,
                              width_parking: parkingWidthController.text,
                              attachments: (listXAttachmentImage.isNotEmpty) ? listXAttachmentImage : null,
                            );
                          },
                          title: AppLocalizations.of(context)!.save,
                          color: ColorManager.textColor,
                          textColor: ColorManager.white,
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: CustomButtonHome(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          title: AppLocalizations.of(context)!.cancel,
                          cancel: true,
                          color: ColorManager.white,
                          textColor: ColorManager.textColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> getImage({image1, image2, list, bool one = true, list2}) => showModalBottomSheet<void>(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(20.0),
        topRight: Radius.circular(20.0),
      ),
    ),
    backgroundColor: Colors.white,
    context: context,
    builder: (BuildContext context) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                AppLocalizations.of(context)!.selectPhoto,
                style: TextStyle(fontSize: 20, color: ColorManager.textColor),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () async {
                          await getProfileImageByGallery(
                            image1: image1,
                            image2: image2,
                            list: list,
                            list2: list2,
                            one: one,
                          );
                          Navigator.of(context).pop();
                        },
                        child: Icon(Icons.image, size: 60, color: ColorManager.textColor),
                      ),
                      SizedBox(height: 5),
                      Text(AppLocalizations.of(context)!.gallery),
                    ],
                  ),
                  Column(
                    children: [
                      InkWell(
                        onTap: () async {
                          await getProfileImageByCam(
                            image1: image1,
                            image2: image2,
                            list: list,
                            list2: list2,
                            one: one,
                          );
                          Navigator.of(context).pop();
                        },
                        child: Icon(Icons.camera_alt, size: 60, color: ColorManager.textColor),
                      ),
                      SizedBox(height: 5),
                      Text(AppLocalizations.of(context)!.camera),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
