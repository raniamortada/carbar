import 'dart:io';
import 'package:carbar/controller/employee_cubit/cubit.dart';
import 'package:carbar/controller/employee_cubit/state.dart';
import 'package:carbar/controller/salary_cubit/cubit.dart';
import 'package:carbar/controller/salary_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class SalaryScreen extends StatefulWidget {

  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen> {
  var countDayWorkingController = TextEditingController();
  var amountDayController = TextEditingController();
  var totalAmountController = TextEditingController();
  var descriptionController = TextEditingController();
  var totalDiscountAmountController = TextEditingController();
  var totalAmountIncentivesController = TextEditingController();
  var socialSecurityAmountController = TextEditingController();
  var amountDueController = TextEditingController();
  var amountPaidController = TextEditingController();
  var remainingAmountController = TextEditingController();
  String? selectEmployee;
  final picker = ImagePicker();
  XFile? XImageFileAttachment;
  File? attachmentImage;
  List listAttachmentImage = [];
  List<XFile> listXAttachmentImage = [];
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
          BlocProvider(create: (context)=> SalaryCubit()),
          BlocProvider(create: (context)=> EmployeeCubit()..getEmployee())
        ],
        child: BlocConsumer<SalaryCubit, SalaryState>(
          listener: (context, state){},
          builder: (context, state){
            if(state is AddSalaryLoadingState){
              return Scaffold(
                body: Center(child: CircularProgressIndicator(),),
              );
            }else{
              return SafeArea(
                child: Scaffold(
                  backgroundColor: ColorManager.white,
                  body: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          buildHeader(title:AppLocalizations.of(context)!.addNewClient),
                          SizedBox(
                            height: 40,
                          ),
                          Expanded(
                            child: ListView(
                              children: [
                                BlocConsumer<EmployeeCubit, EmployeeState>(
                                  listener: (context, state){},
                                  builder: (context, state){
                                    return buildDropdownButton(
                                        onChange: (value) {
                                          setState(() {
                                            selectEmployee = value;
                                          });
                                        },
                                        hint: AppLocalizations.of(context)!.employeeNam,
                                        item: EmployeeCubit.get(context).allEmployees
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
                                        value: selectEmployee);
                                  },
                                ),
                                SizedBox(height: 12,),
                                buildTextField(AppLocalizations.of(context)!.countDayWorking, countDayWorkingController),
                                buildTextField(AppLocalizations.of(context)!.amountDay, amountDayController,
                                onChange: (String? value){
                                  setState(() {
                                  });
                                }
                                ),
                                buildTextField(
                                    (amountDayController.text.isNotEmpty &&countDayWorkingController.text.isNotEmpty )? "${int.parse(countDayWorkingController.text) * int.parse(amountDayController.text)}": "Total Amount",
                                    totalAmountController,
                                onChange: (String? value){
                                  setState(() {
                                    value = "${int.parse(countDayWorkingController.text) * int.parse(amountDayController.text)}";
                                    totalAmountController.text = "${int.parse(countDayWorkingController.text) * int.parse(amountDayController.text)}";
                                  });
                                }
                                ),
                                buildTextField(AppLocalizations.of(context)!.totalDiscountAmount, totalDiscountAmountController),
                                buildTextField(AppLocalizations.of(context)!.totalAmountIncentives, totalAmountIncentivesController),
                                buildTextField(AppLocalizations.of(context)!.socialSecurityAmount, socialSecurityAmountController,
                                onChange: (String? value){
                                  setState(() {
                                    totalAmountController.text = "${int.parse(countDayWorkingController.text) * int.parse(amountDayController.text)}";
                                  });
                                }
                                ),
                                buildTextField(
                                  (totalAmountController.text.isNotEmpty && totalDiscountAmountController.text.isNotEmpty && totalAmountIncentivesController.text.isNotEmpty && socialSecurityAmountController.text.isNotEmpty)?
                                  "${int.parse(totalAmountController.text) - (int.parse(totalDiscountAmountController.text) + int.parse(totalAmountIncentivesController.text) - int.parse(socialSecurityAmountController.text))}" : "Amount Due", amountDueController,
                                onChange: (String? value){
                                    setState(() {
                                      value = "${int.parse(totalAmountController.text) - (int.parse(totalDiscountAmountController.text) + int.parse(totalAmountIncentivesController.text) - int.parse(socialSecurityAmountController.text))}";
                                      amountDueController.text = "${int.parse(totalAmountController.text) - (int.parse(totalDiscountAmountController.text) + int.parse(totalAmountIncentivesController.text) - int.parse(socialSecurityAmountController.text))}";

                                    });
                                }),
                                buildTextField(AppLocalizations.of(context)!.amountPaid, amountPaidController,
                                onChange: (String? value){
                                  setState(() {
                                    amountDueController.text = "${int.parse(totalAmountController.text) - (int.parse(totalDiscountAmountController.text) + int.parse(totalAmountIncentivesController.text) - int.parse(socialSecurityAmountController.text))}";
                                  });
                                }
                                ),
                                buildTextField(
                                  (amountDueController.text.isNotEmpty && amountPaidController.text.isNotEmpty)?"${int.parse(amountDueController.text) - int.parse(amountPaidController.text)}" : "Remaining Amount", remainingAmountController,
                                onChange: (String? value){
                                  value = "${int.parse(amountDueController.text) - int.parse(amountPaidController.text)}";
                                  remainingAmountController.text = "${int.parse(amountDueController.text) - int.parse(amountPaidController.text)}";
                                }
                                ),
                                SizedBox(height: 20),
                                Center(
                                  child: Column(
                                    children: [
                                      Text(AppLocalizations.of(context)!.addAllNotes,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: ColorManager.textColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                buildTextFieldMaxlin(AppLocalizations.of(context)!.addAttachment,
                                    descriptionController),
                                SizedBox(height: 10),
                                ButtonId(onPressed: ()async{
                                  await getImage(
                                      image1: attachmentImage,
                                      image2: XImageFileAttachment,
                                      list2: listXAttachmentImage,
                                      one: false,
                                      list: listAttachmentImage);
                                }, title: AppLocalizations.of(context)!.addAttachment),
                                SizedBox(height: 20,),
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
                                SizedBox(
                                  height: 20,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: CustomButtonHome(
                                        onPressed: () {
                                          SalaryCubit.get(context).postSalary(
                                              employee_id: selectEmployee.toString(),
                                              count_days_working: countDayWorkingController.text,
                                              amount_day: amountDayController.text,
                                              total_amount: totalAmountController.text,
                                              total_discount_amount: totalDiscountAmountController.text,
                                              total_amount_incentives: totalAmountIncentivesController.text,
                                              social_security_amount: socialSecurityAmountController.text,
                                              amount_due: amountDueController.text,
                                              amount_paid: amountPaidController.text,
                                              remaining_amount: remainingAmountController.text,
                                            notes: (descriptionController.text.isNotEmpty)? descriptionController.text: null,
                                            attachments: listXAttachmentImage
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
                              ],
                            ),
                          )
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
                                    image2: image2,
                                    list: list,
                                    list2: list2,
                                  one: one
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
                                    list2: list2,
                                  one: one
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
