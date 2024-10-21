import 'dart:io';
import 'package:carbar/controller/client_cubit/cubit.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/controller/company_cubit/cubit.dart';
import 'package:carbar/controller/company_cubit/state.dart';
import 'package:carbar/controller/issuance_blog_cubit/cubit.dart';
import 'package:carbar/controller/issuance_blog_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';

class IssuanceScreen extends StatefulWidget {
  @override
  State<IssuanceScreen> createState() => _IssuanceScreenState();
}

class _IssuanceScreenState extends State<IssuanceScreen> {
  var loginDateController = TextEditingController();
  var logoutDateController = TextEditingController();
  var totalAmoutController = TextEditingController();
  var discountController = TextEditingController();
  var needAmountController = TextEditingController();
  var realDateController = TextEditingController();
  var floorNumberController = TextEditingController();
  var accountNumberController = TextEditingController();
  final picker = ImagePicker();
  List listClientImage = [];
  List<XFile> listXClientImage = [];
  XFile? XImageFileClient;
  File? clientImage;
  String? selectCompany;
  DateTime? _selectedDate;
  DateTime? _selectedOtherDate;
  DateTime? _selectedRealDate;
  var selectedDate;
  var selectedOtherDate;
  var selectedRealDate;
  Future<void> _selectDate(BuildContext context, date, bool? other,) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (other == false) _selectedDate = picked;
        if (other == true) _selectedOtherDate = picked;
        var outputFormat = DateFormat('yyyy-MM-dd');
        var outputDate = outputFormat.format((other == false) ? _selectedDate! : _selectedOtherDate!);
        if (other == false) selectedDate = outputDate;
        if (other == true) selectedOtherDate = outputDate;
        print(date);
      });
    }
  }
  Future<void> _selectRealDate(BuildContext context, date,) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _selectedRealDate = picked;
        var outputFormat = DateFormat('yyyy-MM-dd');
        var outputDate = outputFormat.format(_selectedRealDate!);
        selectedRealDate = outputDate;
        print(date);
      });
    }
  }
  Future<void> getProfileImageByCam({
    image1,
    image2,
    list,
    list2,
    one,
  }) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.camera);
    if (imageFileProfile == null) return;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if (one == false) list.add({"image": image2, "view": image1});
      if (one == false) list2.add(image2);
    });
    print(image1);
  }

  Future<void> getProfileImageByGallery({
    image1,
    image2,
    list,
    list2,
    one,
  }) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.gallery);
    if (imageFileProfile == null) return;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if (one == false) list.add({"image": image2, "view": image1});
      if (one == false) list2.add(image2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(providers: [
      BlocProvider(create: (context)=> CompanyCubit()..getCompany()),
      BlocProvider(create: (context)=> IssuanceCubit()),
    ], child:  BlocConsumer<IssuanceCubit, IssuanceState>(
      listener: (context, state) {
        if (state is AddIssuanceBlogSuccessState) {
          Fluttertoast.showToast(
              msg: AppLocalizations.of(context)!.addIssuanceBlogSuccessful,
              backgroundColor: Colors.green.shade400);
        }
      },
      builder: (context, state) {
        if (state is AddIssuanceBlogLoadingState) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else {
          return SafeArea(
            child: Scaffold(
              backgroundColor: ColorManager.white,
              body: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    buildHeader(title: AppLocalizations.of(context)!.issuingPlug),
                    SizedBox(height: 40),
                    Expanded(
                      child: ListView(
                        children: [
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
                          SizedBox(height: 12,),
                          Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  await _selectDate(context, selectedDate, false);
                                },
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Container(
                                    height: 55,
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        border:
                                        Border.all(color:const Color(0xFF000000))),
                                    child: Text(
                                      (selectedDate != null) ? '$selectedDate' : AppLocalizations.of(context)!.login,
                                      style: const TextStyle(
                                          fontFamily: 'HeadlandOne',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff000000)),
                                    ),
                                  ),
                                ),
                              )),
                          Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  await _selectDate(context, selectedOtherDate, true);
                                },
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Container(
                                    height: 55,
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        border:
                                        Border.all(color:const Color(0xFF000000))),
                                    child: Text(
                                      (selectedOtherDate != null) ? '$selectedOtherDate' : AppLocalizations.of(context)!.logout,
                                      style: const TextStyle(
                                          fontFamily: 'HeadlandOne',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff000000)),
                                    ),
                                  ),
                                ),
                              )),
                          buildTextField(
                              AppLocalizations.of(context)!.totalAmount,
                              totalAmoutController),
                          buildTextField(
                              AppLocalizations.of(context)!.discounts,
                              discountController),
                          buildTextField(
                              AppLocalizations.of(context)!.amountRequired,
                              needAmountController),
                          Expanded(
                              child: GestureDetector(
                                onTap: () async {
                                  await _selectRealDate(context, selectedRealDate,);
                                },
                                child: Padding(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                                  child: Container(
                                    height: 55,
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(6),
                                        border:
                                        Border.all(color:const Color(0xFF000000))),
                                    child: Text(
                                      (selectedRealDate != null) ? '$selectedRealDate' : AppLocalizations.of(context)!.actualTimeToCreateInvoice,
                                      style: const TextStyle(
                                          fontFamily: 'HeadlandOne',
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff000000)),
                                    ),
                                  ),
                                ),
                              )),
                          buildTextField(
                          AppLocalizations.of(context)!.floorNumber,
                              floorNumberController),
                          buildTextField(
                          AppLocalizations.of(context)!.accountingAccountNumber,
                              accountNumberController),

                          SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: CustomButtonHome(
                                  onPressed: () {
                                    IssuanceCubit.get(context).postIssuanceBlog(
                                      total_amount: totalAmoutController.text,
                                      discount: discountController.text,
                                      company_id: selectCompany.toString(),
                                      accounting_account_number: accountNumberController.text,
                                      floor_number: floorNumberController.text,
                                      logging_date: selectedDate.toString(),
                                      logout_date: selectedOtherDate.toString()
                                    );
                                  },
                                  title: AppLocalizations.of(context)!.save,
                                  cancel: false,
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
    ));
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
                                await image2 == null
                                    ? null
                                    : Image.asset("assets/images/profileImage.png");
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
                                  color: ColorManager.textColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                                await image2 == null
                                    ? null
                                    : Image.asset("assets/images/profileImage.png");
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
                              style: TextStyle(
                                  color: ColorManager.textColor,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          });
}
