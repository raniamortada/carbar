import 'dart:io';

import 'package:carbar/controller/company_cubit/cubit.dart';
import 'package:carbar/controller/company_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_picker/image_picker.dart';

class CompanyScreen extends StatefulWidget {
  const CompanyScreen({super.key});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController receiptMessageController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController facebookLinkController = TextEditingController();
  final TextEditingController instagramLinkController = TextEditingController();
  final TextEditingController snapchatLinkController = TextEditingController();
  final TextEditingController twitterLinkController = TextEditingController();
  final TextEditingController youtubeLinkController = TextEditingController();
  final TextEditingController linkedinLinkController = TextEditingController();
  final TextEditingController websiteLinkController = TextEditingController();
  final TextEditingController currencyController = TextEditingController();
  final TextEditingController commercialRegisterController = TextEditingController();
  final TextEditingController roleNameController = TextEditingController();
  String? selectCompany;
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
  void dispose() {
    companyNameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    countryController.dispose();
    cityController.dispose();
    locationController.dispose();
    addressController.dispose();
    receiptMessageController.dispose();
    descriptionController.dispose();
    facebookLinkController.dispose();
    instagramLinkController.dispose();
    snapchatLinkController.dispose();
    twitterLinkController.dispose();
    youtubeLinkController.dispose();
    linkedinLinkController.dispose();
    websiteLinkController.dispose();
    currencyController.dispose();
    commercialRegisterController.dispose();
    roleNameController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=> CompanyCubit()..getCompanyType(),
    child: BlocConsumer<CompanyCubit, CompanyState>(
      listener: (context, state){
        if(state is AddCompanySuccessState){
          Fluttertoast.showToast(
            msg: AppLocalizations.of(context)!.add_company_successfully.toString(),
            backgroundColor: Colors.green.shade400,
          );
        }
      },
      builder: (context, state){
        if(state is AddCompanyLoadingState){
          return Scaffold(body: Center(child: CircularProgressIndicator(),),);
        }else{
          return SafeArea(
            child: Scaffold(
              backgroundColor: ColorManager.white,
              body: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      buildHeader(title: AppLocalizations.of(context)!.createNewCompany),
                    buildDropdownButton(
                        onChange: (value) {
                          setState(() {
                            selectCompany = value;
                          });
                        },
                        hint: AppLocalizations.of(context)!.companyType,
                        item: CompanyCubit.get(context).allCompanyType
                            .map((value) {
                          return DropdownMenuItem(
                            value: value['id'].toString(),
                            child: Text(
                              value['type'],
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000)
                                      .withOpacity(0.74)),
                            ),
                          );
                        }).toList(),
                        value: selectCompany),
                      buildTextField(AppLocalizations.of(context)!.fullName, companyNameController),
                      buildTextField(AppLocalizations.of(context)!.username, usernameController),
                      buildTextField(AppLocalizations.of(context)!.email, emailController),
                      buildTextField(AppLocalizations.of(context)!.phoneNumber, phoneController),
                      buildTextField(AppLocalizations.of(context)!.commercialRegister, commercialRegisterController),
                      buildTextField(AppLocalizations.of(context)!.password, passwordController),
                      buildTextField(AppLocalizations.of(context)!.country, countryController),
                      buildTextField(AppLocalizations.of(context)!.city, cityController),
                      buildTextField(AppLocalizations.of(context)!.location, locationController),
                      buildTextField(AppLocalizations.of(context)!.fullAddress, addressController),
                      buildTextField(AppLocalizations.of(context)!.receiptMessage, receiptMessageController),
                      buildTextField(AppLocalizations.of(context)!.summary, descriptionController),
                      buildTextField(AppLocalizations.of(context)!.roleName, roleNameController),
                      SizedBox(height: 40),

                      Text(
                        AppLocalizations.of(context)!.addAllNotes,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: ColorManager.textColor,
                        ),
                      ),
                      buildTextFieldMaxlin(AppLocalizations.of(context)!.description, descriptionController),

                      SizedBox(height: 20),
                      buildTextField(AppLocalizations.of(context)!.facebookLink, facebookLinkController),
                      buildTextField(AppLocalizations.of(context)!.instagramLink, instagramLinkController),
                      buildTextField(AppLocalizations.of(context)!.snapchatLink, snapchatLinkController),
                      buildTextField(AppLocalizations.of(context)!.twitterLink, twitterLinkController),
                      buildTextField(AppLocalizations.of(context)!.youtubeLink, youtubeLinkController),
                      buildTextField(AppLocalizations.of(context)!.linkedinLink, linkedinLinkController),
                      buildTextField(AppLocalizations.of(context)!.websiteLink, websiteLinkController),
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
                      SizedBox(height: 20,),
                      SizedBox(height: 20),
                      Center(
                        child: Text(
                          AppLocalizations.of(context)!.companyLogo,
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
                                        text:
                                            "${AppLocalizations.of(context)!.dropYourImage}\n"
                                            "${AppLocalizations.of(context)!.orSelect}",
                                        style: TextStyle(
                                            color: Colors.grey,
                                            fontSize: 10),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text: AppLocalizations.of(context)!.clickToBrowse,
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

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: CustomButtonHome(
                              cancel: false,
                              onPressed: () {
                              CompanyCubit.get(context).postCompany(
                                  full_name: companyNameController.text,
                                  user_name: usernameController.text,
                                  email: emailController.text,
                                  phone: phoneController.text,
                                  password: passwordController.text,
                                  commercial_register: commercialRegisterController.text,
                                  location: locationController.text,
                                  address: addressController.text,
                                  message: receiptMessageController.text,
                                  facebook_url: (facebookLinkController.text.isNotEmpty) ?facebookLinkController.text : null,
                                  Instagram_url: (instagramLinkController.text.isNotEmpty) ?instagramLinkController.text : null,
                                  snap_chat_url: (snapchatLinkController.text.isNotEmpty) ?snapchatLinkController.text : null,
                                  twitter_url: (twitterLinkController.text.isNotEmpty) ?twitterLinkController.text : null,
                                  you_tube_url: (youtubeLinkController.text.isNotEmpty) ?youtubeLinkController.text : null,
                                  linkedIn_url: (linkedinLinkController.text.isNotEmpty) ?linkedinLinkController.text : null,
                                  role_name: roleNameController.text,
                                  type_company_id: selectCompany.toString(),
                                  parking_logo: (listXAttachmentImage.isNotEmpty)? listXAttachmentImage :null,
                                  image: (listXClientImage.isNotEmpty) ? listXClientImage : null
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
