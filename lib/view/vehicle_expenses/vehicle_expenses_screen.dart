import 'dart:io';

import 'package:carbar/controller/company_cubit/cubit.dart';
import 'package:carbar/controller/company_cubit/state.dart';
import 'package:carbar/controller/expense_cubit/cubit.dart';
import 'package:carbar/controller/expense_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

class VehicleExpensesScreen extends StatefulWidget {
  const VehicleExpensesScreen({super.key});

  @override
  State<VehicleExpensesScreen> createState() => _VehicleExpensesScreenState();
}

class _VehicleExpensesScreenState extends State<VehicleExpensesScreen> {
  final TextEditingController payeeController = TextEditingController();
  final TextEditingController carNumberController = TextEditingController();
  final TextEditingController carTypeController = TextEditingController();
  final TextEditingController driverNameController = TextEditingController();
  final TextEditingController totalPriceController = TextEditingController();
  final TextEditingController paidAmountController = TextEditingController();
  final TextEditingController remainingAmountController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String? selectExpenseType;
  String? selectCompany;
  final picker = ImagePicker();
  List listIDImage = [];
  List<XFile> listXIDImage = [];
  XFile? XImageFileIdentity;
  File? identityImage;
  Future<void> getProfileImageByCam(
      {image1, image2, list, list2}) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.camera);
    if (imageFileProfile == null) return;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      list.add({"image": image2, "view": image1});
      list2.add(image2);
    });
    print(image1);
  }

  Future<void> getProfileImageByGallery(
      {image1, image2, list, list2}) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.gallery);
    if (imageFileProfile == null) return null;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      list.add({"image": image2, "view": image1});
      list2.add(image2);
    });
  }
  @override
  void dispose() {
    payeeController.dispose();
    carNumberController.dispose();
    carTypeController.dispose();
    driverNameController.dispose();
    totalPriceController.dispose();
    paidAmountController.dispose();
    remainingAmountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (context)=> ExpenseCubit()..getExpenseType()),
      BlocProvider(create: (context)=> CompanyCubit()..getCompany()),
    ], child: BlocConsumer<ExpenseCubit, ExpenseState>(
      listener: (context, state){
        if(state is AddCarExpenseSuccessState){
          Fluttertoast.showToast(
            msg: AppLocalizations.of(context)!.addClientTypeSuccessfully,
            backgroundColor: Colors.green.shade400,
          );
        }
      },
      builder: (context, state){
        if(state is AddCarExpenseLoadingState){
          return Scaffold(body: Center(child: CircularProgressIndicator(),),);
        }else {
          return SafeArea(
            child: Scaffold(
              backgroundColor: ColorManager.white,
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Expanded(
                      child: ListView(
                        children: [
                          buildHeader(title: AppLocalizations.of(context)!.vehicleExpenses),
                          SizedBox(height: 40),
                          BlocConsumer<CompanyCubit, CompanyState>(
                            listener: (context, state){},
                            builder: (context, state){
                              return buildDropdownButton(
                                  onChange: (value) {
                                    setState(() {
                                      selectCompany = value;
                                    });
                                  },
                                  hint: AppLocalizations.of(context)!.selectCompany,
                                  item: CompanyCubit.get(context)
                                      .allCompanys
                                      .map((value) {
                                    return DropdownMenuItem(
                                      value: value['id'].toString(),
                                      child: Text(
                                        value['name'],
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w400,
                                            color: Color(0xff000000)
                                                .withOpacity(0.74)),
                                      ),
                                    );
                                  }).toList(),
                                  value: selectCompany);
                            },
                          ),
                          SizedBox(height: 20,),
                          buildDropdownButton(
                              onChange: (value) {
                                setState(() {
                                  selectExpenseType = value;
                                });
                              },
                              hint: AppLocalizations.of(context)!.selectExpenseType,
                              item: ExpenseCubit.get(context)
                                  .allExpenseTypes
                                  .map((value) {
                                return DropdownMenuItem(
                                  value: value['id'].toString(),
                                  child: Text(
                                    value['name'],
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        color: Color(0xff000000)
                                            .withOpacity(0.74)),
                                  ),
                                );
                              }).toList(),
                              value: selectExpenseType),
                          SizedBox(height: 12,),
                          buildTextField(AppLocalizations.of(context)!.payeeName, payeeController),
                          buildTextField(AppLocalizations.of(context)!.carNumber, carNumberController),
                          buildTextField(AppLocalizations.of(context)!.carType, carTypeController),
                          buildTextField(AppLocalizations.of(context)!.driverName, driverNameController),
                          buildTextField(AppLocalizations.of(context)!.totalPrice, totalPriceController),
                          buildTextField(AppLocalizations.of(context)!.paidAmount, paidAmountController,
                          onChange: (String? value){
                            setState(() {
                              remainingAmountController.text = "${int.parse(totalPriceController.text) - int.parse(paidAmountController.text)}";
                            });
                          }
                          ),
                          buildTextField((remainingAmountController.text.isNotEmpty)?"${int.parse(totalPriceController.text) - int.parse(paidAmountController.text)}" : AppLocalizations.of(context)!.remainingAmount, remainingAmountController,
                          onChange: (String? value){
                            value = "${int.parse(totalPriceController.text) - int.parse(paidAmountController.text)}";
                            remainingAmountController.text = "${int.parse(totalPriceController.text) - int.parse(paidAmountController.text)}";
                          }
                          ),
                          SizedBox(height: 20),
                          Center(
                            child: Column(
                              children: [
                                Text(
                                  AppLocalizations.of(context)!.addAllNotes,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: ColorManager.textColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          buildTextFieldMaxlin(AppLocalizations.of(context)!.description, descriptionController),
                          SizedBox(height: 20),
                          ButtonId(
                              onPressed: () async {
                                await getImage(
                                    image1: identityImage,
                                    image2: XImageFileIdentity,
                                    list2: listXIDImage,
                                    list: listIDImage);
                              },
                              title: AppLocalizations.of(context)!.addAttachment),
                          SizedBox(
                            height: 20,
                          ),
                          GridView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: listIDImage.length,
                            gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4),
                            itemBuilder: (c, i) {
                              return buildCustomContainer(
                                  file: listIDImage[i]['view']);
                            },
                          ),
                          SizedBox(height: 40,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: CustomButtonHome(
                                  cancel: false,
                                  onPressed: () {
                                    ExpenseCubit.get(context).postCarExpense(
                                        recipientName: payeeController.text,
                                        company_id: selectCompany.toString(),
                                        type_expense_id: selectExpenseType.toString(),
                                        car_number: carNumberController.text,
                                        type_car: carTypeController.text,
                                        driver_name: driverNameController.text,
                                        notes: descriptionController.text,
                                        remaining_amount: remainingAmountController.text,
                                        total_amount: totalPriceController.text,
                                        amount_paid: paidAmountController.text,
                                        attachments: listXIDImage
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
                  ],
                ),
              ),
            ),
          );
        }
      },
    )
    );
  }
  Future<void> getImage({image1, image2, list, bool one = true, list2}) =>
      showModalBottomSheet<void>(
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
                    Text(AppLocalizations.of(context)!.selectPhoto,
                      style: TextStyle(
                          fontSize: 20, color: ColorManager.textColor),
                    ),
                    SizedBox(
                      height: 10,
                    ),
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
                                    list2: list2
                                );
                                await image2 == null
                                    ? null
                                    : Image.asset(
                                    "assets/images/profileImage.png");
                                Navigator.pop(context);
                              },
                              child: CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.image,
                                  color: ColorManager.textColor,
                                ),
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.gallery,
                              style: TextStyle(
                                  fontSize: 18, color: ColorManager.textColor),
                            ),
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
                                    list2: list2
                                );
                                print(image1);
                                print(image2);
                                await image2 == null
                                    ? null
                                    : Image.asset(
                                    "assets/images/profileImage.png");
                                Navigator.pop(context);
                              },
                              child: CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.camera,
                                  color: ColorManager.textColor,
                                ),
                              ),
                            ),
                            Text(
                              AppLocalizations.of(context)!.camera,
                              style: TextStyle(fontSize: 18),
                            ),
                          ],
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          });
}
