import 'dart:io';
import 'package:carbar/controller/partner_cubit/cubit.dart';
import 'package:carbar/controller/partner_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

class PartnersAndContributors extends StatefulWidget {
  @override
  State<PartnersAndContributors> createState() => _PartnersAndContributorsState();
}

class _PartnersAndContributorsState extends State<PartnersAndContributors> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController capitalController = TextEditingController();
  final TextEditingController investmentAmountController = TextEditingController();
  final TextEditingController investmentRatioController = TextEditingController();
  final picker = ImagePicker();
  List listClientImage = [];
  List<XFile> listXClientImage = [];
  XFile? XImageFileClient;
  File? clientImage;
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
    return BlocProvider(create: (context)=> PartnerCubit(),
    child: BlocConsumer<PartnerCubit, PartnerState>(
      listener: (context, state){
        if(state is AddPartnerSuccessState){
          Fluttertoast.showToast(
              msg: "Add Partner Successfully",
              backgroundColor: Colors.green.shade400);
        }
      },
      builder: (context, state){
        if(state is AddPartnerLoadingState){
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
                      buildHeader(title: AppLocalizations.of(context)!.partnersContributors),
                      Expanded(
                        child: ListView(
                          children: [
                            buildTextField(AppLocalizations.of(context)!.contributorName, nameController),
                            buildTextField(AppLocalizations.of(context)!.phoneNumber, phoneController),
                            buildTextField(AppLocalizations.of(context)!.email, emailController),
                            buildTextField(AppLocalizations.of(context)!.capital, capitalController),
                            buildTextField(AppLocalizations.of(context)!.investmentAmount, investmentAmountController),
                            buildTextField(AppLocalizations.of(context)!.investmentRatio, investmentRatioController),
                            SizedBox(height: 20),
                            Center(
                              child: Text(
                                "صورة العميل",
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
                                    image1: clientImage,
                                    image2: XImageFileClient,
                                    list2: listXClientImage,
                                    one: false,
                                    list: listClientImage);
                                print('LAWYER IMAGE -----> ${listClientImage}');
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
                                          child: listClientImage.isEmpty
                                              ? SvgPicture.asset(
                                            "assets/SVG/images/ph_image-bold.svg",
                                            fit: BoxFit.contain,
                                          )
                                              : Image(
                                            image: FileImage(listClientImage[0]['view']),
                                            fit: BoxFit.fill,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: RichText(
                                            textAlign: TextAlign.center,
                                            text: TextSpan(
                                              text:"${AppLocalizations.of(context)!.dropYourImage}\n${AppLocalizations.of(context)!.orSelect}",
                                              style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 10),
                                              children: <TextSpan>[
                                                TextSpan(
                                                  text:AppLocalizations.of(context)!.clickToBrowse,
                                                  style: TextStyle(
                                                      color:
                                                      ColorManager.textColor,
                                                      fontSize: 10),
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
                            SizedBox(height: 20,),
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
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CustomButtonHome(
                            onPressed: () {
                              PartnerCubit.get(context).postPartner(
                                  name: nameController.text,
                                  email: emailController.text,
                                  capital: capitalController.text,
                                  investment_amount: investmentAmountController.text,
                                  investment_ratio: investmentRatioController.text,
                                  phoneNumber: phoneController.text,
                                  attachments: (listXAttachmentImage.isNotEmpty)? listXAttachmentImage : null,
                                  photo: (listXClientImage.isNotEmpty)?listXClientImage : null
                              );
                            },
                            title: AppLocalizations.of(context)!.save,
                            color: ColorManager.textColor,
                            textColor: ColorManager.white,
                          ),
                          CustomButtonHome(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            title: AppLocalizations.of(context)!.cancel,
                            color: ColorManager.white,
                            textColor: ColorManager.textColor,
                          ),
                        ],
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
                            Text(AppLocalizations.of(context)!.gallery,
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
