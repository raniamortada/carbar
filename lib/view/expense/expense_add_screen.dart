import 'dart:io';
import 'package:carbar/controller/expense_cubit/cubit.dart';
import 'package:carbar/controller/expense_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddExpenseScreen extends StatefulWidget {
  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final TextEditingController expenseNameController = TextEditingController();
  final TextEditingController itemNameController = TextEditingController();
  final TextEditingController descriptionItemController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController totalPriceController = TextEditingController();
  final TextEditingController amountPaidController = TextEditingController();
  final TextEditingController remainingAmountController = TextEditingController();
  String? selectExpenseType;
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
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=> ExpenseCubit()..getExpenseType(),
    child: BlocConsumer<ExpenseCubit, ExpenseState>(
      listener: (context, state){
        if(state is AddExpenseSuccessState){
          Fluttertoast.showToast(
              msg: "${AppLocalizations.of(context)!.add_successfully.toString()}",
              backgroundColor: Colors.green.shade400);
        }
      },
      builder: (context, state){
        if(state is AddExpenseLoadingState){
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }else{
          return SafeArea(
            child: Scaffold(
              backgroundColor: ColorManager.white,
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      buildHeader(title: AppLocalizations.of(context)!.administrativeExpenses),
                      Expanded(
                        child: ListView(
                          children: [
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
                            buildTextField(AppLocalizations.of(context)!.expenseName,expenseNameController),
                            buildTextField(AppLocalizations.of(context)!.itemName,itemNameController),
                            buildTextField(AppLocalizations.of(context)!.descriptionItem,descriptionItemController),
                            buildTextField(AppLocalizations.of(context)!.totalPrice,totalPriceController),
                            buildTextField(AppLocalizations.of(context)!.amountPaid,amountPaidController,
                            onChange: (String? value){
                              setState(() {
                              });
                            }
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Container(
                                height: 55,
                                width: double.infinity,
                                alignment: Alignment.centerRight,
                                padding: EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: Color(0xFF000000))),
                                child: Text((totalPriceController.text.isNotEmpty && amountPaidController.text.isNotEmpty)?
                                "${int.parse(totalPriceController.text) - int.parse(amountPaidController.text)}" :
                                AppLocalizations.of(context)!.remainingAmount!, style: TextStyle(
                                    fontFamily: 'HeadlandOne',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: Color(0xff000000)),),
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              AppLocalizations.of(context)!.addAllNotes,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            buildTextFieldMaxlin(AppLocalizations.of(context)!.description,descriptionController),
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: CustomButtonHome(
                                    onPressed: () {
                                      ExpenseCubit.get(context).postExpense(
                                          attachments: (listXIDImage.isNotEmpty)?listXIDImage : null,
                                          note: (descriptionController.text.isNotEmpty)? descriptionController.text : null,
                                          amount_paid: amountPaidController.text,
                                          description: descriptionItemController.text,
                                          name: expenseNameController.text,
                                          item_name: itemNameController.text,
                                          remaining_amount: "${int.parse(totalPriceController.text) - int.parse(amountPaidController.text)}",
                                          total_amount: totalPriceController.text,
                                        type_expense_id: selectExpenseType.toString()
                                      );
                                    },
                                    cancel: false,
                                    title: AppLocalizations.of(context)!.save,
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
                  ),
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
