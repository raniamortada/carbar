import 'dart:io';
import 'package:carbar/controller/client_cubit/cubit.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/controller/company_cubit/cubit.dart';
import 'package:carbar/controller/employee_cubit/cubit.dart';
import 'package:carbar/controller/employee_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmployeeScreen extends StatefulWidget {
  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {

  final textController = TextEditingController();
  var fullNameEnController = TextEditingController();
  var nationalNumberController = TextEditingController();
  var addressController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var jopNumberController = TextEditingController();
  var totalSalaryController = TextEditingController();
  var dailySalaryController = TextEditingController();
  var numberWorkingDaysController = TextEditingController();
  String? selectCompany;
  final picker = ImagePicker();
  List listEmployeeImage = [];
  List<XFile> listXEmployeeImage = [];
  XFile? XImageFileEmployee;
  File? employeeImage;
  Future<void> getProfileImageByCam(
      {image1, image2, list, list2, one}) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.camera);
    if (imageFileProfile == null) return;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if(one == false)list.add({"image": image2, "view": image1});
      if(one == false)list2.add(image2);
    });
    print(image1);
  }

  Future<void> getProfileImageByGallery(
      {image1, image2, list, list2, one}) async {
    XFile? imageFileProfile =
    await picker.pickImage(source: ImageSource.gallery);
    if (imageFileProfile == null) return null;
    setState(() {
      image1 = File(imageFileProfile.path);
      image2 = imageFileProfile;
      if(one == false) list.add({"image": image2, "view": image1});
      if(one == false)list2.add(image2);
    });
  }
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context)=> EmployeeCubit(),),
          BlocProvider(create: (context)=> CompanyCubit()..getCompany())
        ],
        child: BlocConsumer<EmployeeCubit, EmployeeState>(
          listener: (context, state){
            if(state is AddEmployeeSuccessState){
              Fluttertoast.showToast(
                  msg: "${AppLocalizations.of(context)!.add_employee_successfully.toString()}",
                  backgroundColor: Colors.green.shade400);
            }
          },
          builder: (context, state){
            if(state is AddEmployeeLoadingState){
              return Scaffold(
                body: Center(
                  child: CircularProgressIndicator(),
                ),
              );
            }else{
              return SafeArea(
                child: Scaffold(
                  backgroundColor: ColorManager.white,
                  body: Padding(
                      padding:  EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          buildHeader(title: AppLocalizations.of(context)!.createNewEmployee),
                          SizedBox(height: 40,),
                          Expanded(
                            child: ListView(
                              children: [
                                buildDropdownButton(
                                    onChange: (value) {
                                      setState(() {
                                        selectCompany = value;
                                      });
                                    },
                                    hint: AppLocalizations.of(context)!.companyName,
                                    item: CompanyCubit.get(context).allCompanys
                                        .map((value) {
                                      return DropdownMenuItem(
                                        value: value['id'].toString(),
                                        child: Text(
                                          value['full_name'],
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xff000000)
                                                  .withOpacity(0.74)),
                                        ),
                                      );
                                    }).toList(),
                                    value: selectCompany),
                                SizedBox(height: 12,),
                                buildTextField(AppLocalizations.of(context)!.fullName,fullNameEnController),
                                buildTextField(AppLocalizations.of(context)!.emailAddress,emailController),
                                buildTextField(AppLocalizations.of(context)!.password,passwordController, isPassword: true),
                                buildTextField(AppLocalizations.of(context)!.phoneNumber,phoneNumberController),
                                buildTextField(AppLocalizations.of(context)!.jopNumber,jopNumberController),
                                buildTextField(AppLocalizations.of(context)!.nationalNumber,nationalNumberController),
                                buildTextField(AppLocalizations.of(context)!.address,addressController),
                                buildTextField(AppLocalizations.of(context)!.totalSalary,totalSalaryController),
                                buildTextField(AppLocalizations.of(context)!.dailyWage,dailySalaryController),
                                buildTextField(AppLocalizations.of(context)!.numberOfWorkingDays,numberWorkingDaysController),
                                SizedBox(height: 20,),
                                Center(
                                  child: Text(
                                    AppLocalizations.of(context)!.imageEmployee,
                                    style: TextStyle(
                                        color: ColorManager.textColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                InkWell(
                                  onTap: () async {
                                    await getImage(
                                        image1: employeeImage,
                                        image2: XImageFileEmployee,
                                        list2: listXEmployeeImage,
                                        one: false,
                                        list: listEmployeeImage);
                                    print('LAWYER IMAGE -----> ${listEmployeeImage}');
                                  },
                                  child: Center(
                                    child: DottedBorder(
                                      color: ColorManager.textColor,
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 0, vertical: 10),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              height: 30,
                                              width: 30,
                                              child: listEmployeeImage.isEmpty
                                                  ? SvgPicture.asset(
                                                "assets/SVG/images/ph_image-bold.svg",
                                                fit: BoxFit.contain,
                                              )
                                                  : Image(
                                                image: FileImage(listEmployeeImage[0]['view']),
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child:Text.rich(
                                                TextSpan(
                                                  text: "${AppLocalizations.of(context)!.dropYourImage} \n",
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                    fontSize: 10,
                                                  ),
                                                  children: <TextSpan>[
                                                    TextSpan(
                                                      text: "${AppLocalizations.of(context)!.orSelect} \n",
                                                      style: TextStyle(
                                                        color: Colors.grey,
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: AppLocalizations.of(context)!.clickToBrowser,
                                                      style: TextStyle(
                                                        color: ColorManager.textColor,
                                                        fontSize: 10,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 50,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: CustomButtonHome(
                                        onPressed: () {
                                          EmployeeCubit.get(context).postEmployee(
                                            address: addressController.text,
                                            email: emailController.text,
                                            full_name: fullNameEnController.text,
                                            password: passwordController.text,
                                            employee_photo: (listXEmployeeImage.isNotEmpty)? listXEmployeeImage : null,
                                            phone: phoneNumberController.text,
                                            job_number: jopNumberController.text,
                                            national_number: nationalNumberController.text,
                                            total_salary: totalSalaryController.text,
                                            daily_salary: dailySalaryController.text,
                                            number_working_days: numberWorkingDaysController.text,
                                            company_id : selectCompany.toString(),
                                          );
                                        },
                                        title: AppLocalizations.of(context)!.save,
                                        cancel: false,
                                        color: ColorManager.textColor, textColor: ColorManager.white,
                                      ),
                                    ),
                                    SizedBox(width: 20,),
                                    Expanded(
                                      child: CustomButtonHome(onPressed: (){Navigator.pop(context);},
                                        title: AppLocalizations.of(context)!.cancel, color: ColorManager.white,
                                        cancel: true,
                                        textColor:ColorManager.textColor ,),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                  ),
                ),
              );
            }
          },
        ),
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
                    Text(
                      AppLocalizations.of(context)!.selectPhoto,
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
                                    one: one,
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
                                    one: one,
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