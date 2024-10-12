import 'dart:io';
import 'package:carbar/controller/client_cubit/cubit.dart';
import 'package:carbar/controller/client_cubit/state.dart';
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
  var fullNameArController = TextEditingController();
  var birthDateController = TextEditingController();
  var addressController = TextEditingController();
  var nationalIdController = TextEditingController();
  var cityOfBirthController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var jopNumberController = TextEditingController();
  var totalSalaryController = TextEditingController();
  var roleController = TextEditingController();
  var ibanController = TextEditingController();
  var clickController = TextEditingController();
  var creatorNameController = TextEditingController();
  var creatorPhoneController = TextEditingController();
  final picker = ImagePicker();
  var selectType;
  List listAttachmentImage = [];
  List<XFile> listXAttachmentImage = [];
  XFile? XImageFileAttachment;
  File? attachmentImage;
  List listContractImage = [];
  List<XFile> listXContractImage = [];
  XFile? XImageFileContract;
  File? contractImage;
  XFile? ImageFileProfile;
  File? profileimage;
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
    return BlocProvider(create: (context)=> EmployeeCubit(),
      child: BlocConsumer<EmployeeCubit, EmployeeState>(
        listener: (context, state){
          if(state is AddEmployeeSuccessState){
            Fluttertoast.showToast(
                msg: "${AppLocalizations.of(context)!.add_employee_successfully.toString()}",
                backgroundColor: Colors.green.shade400);
          }
        },
        builder: (context, state){
          List selectEmployeeType = [
            {
              "name" : AppLocalizations.of(context)!.administrator,
              "value" : "administrative"
            }, {
              "name" : AppLocalizations.of(context)!.collectionEmployee,
              "value" : "collections"
            } ,{
              "name" : AppLocalizations.of(context)!.publicRelations,
              "value" : "PR"
            }, {
              "name" : AppLocalizations.of(context)!.other,
              "value" : "other"
            }
          ];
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
                  child: BlocConsumer<ClientCubit, ClientState>(
                    listener: (context, state) {
                      // TODO: implement listener
                    },
                    builder: (context, state) {
                      if(state is AddClientLoadingState){
                        return Center(child: CircularProgressIndicator());
                      }else{
                        return Column(
                          children: [
                            buildHeader(title: AppLocalizations.of(context)!.createNewEmployee),
                            SizedBox(height: 40,),
                            Expanded(
                              child: ListView(
                                children: [
                                  buildTextField(AppLocalizations.of(context)!.fullName,fullNameEnController),
                                  buildTextField(AppLocalizations.of(context)!.nationalID,nationalIdController),
                                  buildTextField(AppLocalizations.of(context)!.emailAddress,emailController),
                                  buildTextField(AppLocalizations.of(context)!.password,passwordController, isPassword: true),
                                  buildTextField(AppLocalizations.of(context)!.jopNumber,jopNumberController),
                                  buildTextField(AppLocalizations.of(context)!.phoneNumber,phoneNumberController),
                                  buildTextField(AppLocalizations.of(context)!.address,addressController),
                                  buildTextField(AppLocalizations.of(context)!.totalSalary,totalSalaryController),
                                  buildTextField(AppLocalizations.of(context)!.role,roleController),
                                  buildTextField(AppLocalizations.of(context)!.creatorName,creatorNameController),
                                  buildTextField(AppLocalizations.of(context)!.creatorPhone,creatorPhoneController),
                                  buildTextField(AppLocalizations.of(context)!.click,clickController),
                                  buildTextField(AppLocalizations.of(context)!.iban,ibanController),
                                  SizedBox(height: 12,),
                                  buildDropdownButton(
                                      onChange: (value) {
                                        setState(() {
                                          selectType = value;
                                          print(selectType);
                                        });
                                      },
                                      hint: AppLocalizations.of(context)!.selectType,
                                      item: selectEmployeeType
                                          .map((value) {
                                        return DropdownMenuItem(
                                          value: value['value'].toString(),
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
                                      value: selectType),
                                  //buildTextField('City Name',cityOfBirthController),
                                  SizedBox(height: 20),
                                  ButtonId(
                                      onPressed: () async {
                                        await getImage(
                                            one: false,
                                            image1: attachmentImage,
                                            image2: XImageFileAttachment,
                                            list2: listXAttachmentImage,
                                            list: listAttachmentImage);
                                      },
                                      title: AppLocalizations.of(context)!.addAttachment),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GridView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: listAttachmentImage.length,
                                    gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 4),
                                    itemBuilder: (c, i) {
                                      return buildCustomContainer(
                                          file: listAttachmentImage[i]['view']);
                                    },
                                  ),
                                  SizedBox(height: 20),
                                  ButtonId(
                                      onPressed: () async {
                                        await getImage(
                                            one: false,
                                            image1: contractImage,
                                            image2: XImageFileContract,
                                            list2: listXContractImage,
                                            list: listContractImage);
                                      },
                                      title: AppLocalizations.of(context)!.addContract),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  GridView.builder(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: listContractImage.length,
                                    gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 4),
                                    itemBuilder: (c, i) {
                                      return buildCustomContainer(
                                          file: listContractImage[i]['view']);
                                    },
                                  ),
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
                                            // EmployeeCubit.get(context).addEmployee(
                                            //     address: addressController.text,
                                            //     iban: ibanController.text,
                                            //     click: clickController.text,
                                            //     creator_name: creatorNameController.text ,
                                            //     creator_phone: creatorPhoneController.text,
                                            //     role: roleController.text,
                                            //     typr: selectType.toString(),
                                            //     email: emailController.text,
                                            //     name: fullNameEnController.text,
                                            //     password: passwordController.text,
                                            //     attachments: listXAttachmentImage,
                                            //     phone_number: phoneNumberController.text,
                                            //     job_number: jopNumberController.text,
                                            //     national_number: nationalIdController.text,
                                            //     total_salary: totalSalaryController.text,
                                            //     contract_image: listXContractImage,
                                            //     identity_image: listXEmployeeImage
                                            // );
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
                        );
                      }

                    },
                  ),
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