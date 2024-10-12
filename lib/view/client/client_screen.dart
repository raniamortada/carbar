import 'dart:io';
import 'package:carbar/controller/client_cubit/cubit.dart';
import 'package:carbar/controller/client_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

class NewClientScreen extends StatefulWidget {

  @override
  State<NewClientScreen> createState() => _NewClientScreenState();
}

class _NewClientScreenState extends State<NewClientScreen> {
  var nameEnController = TextEditingController();
  var addressController = TextEditingController();
  var phoneNumberController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var countryController = TextEditingController();
  var cityController = TextEditingController();
  final picker = ImagePicker();
  List listClientImage = [];
  List<XFile> listXClientImage = [];
  XFile? XImageFileClient;
  File? clientImage;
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
    return BlocProvider(create: (context)=> ClientCubit(),
    child: BlocConsumer<ClientCubit, ClientState>(
      listener: (context, state){
        if(state is AddClientSuccessState){
          Fluttertoast.showToast(
              msg: "Add Client Successfully",
              backgroundColor: Colors.green.shade400);
        }
      },
      builder: (context, state){
        if(state is AddClientLoadingState){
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
                      buildHeader(title: "إضافة عميل جديد"),
                      SizedBox(
                        height: 40,
                      ),
                      Expanded(
                        child: ListView(
                          children: [
                            buildTextField("الإسم كاملاً", nameEnController),
                            buildTextField("رقم الهاتف", phoneNumberController),
                            buildTextField("الدولة", countryController),
                            buildTextField("المدينة", cityController),
                            buildTextField("العنوان", addressController),
                            buildTextField("البريد الإلكتروني", emailController),
                            buildTextField("كلمة المرور", passwordController, isPassword: true),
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
                                              text:
                                              "Drop Your Image\n"
                                                  "orSelect",
                                              style: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 10),
                                              children: <TextSpan>[
                                                TextSpan(
                                                  text: "Click To Browser",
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
                            SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: CustomButtonHome(
                                    onPressed: () {
                                      ClientCubit.get(context).postClient(
                                          email: emailController.text,
                                          password: passwordController.text,
                                          address: addressController.text,
                                          phoneNumber: phoneNumberController.text,
                                          image: listXClientImage,
                                          name: nameEnController.text
                                      );
                                    },
                                    title: "Save",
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
                                    title: "Cancel",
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
                      "selectPhoto",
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
                              "gallery",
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
                              "camera",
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
