import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CompanyScreen extends StatefulWidget {
  const CompanyScreen({super.key});

  @override
  State<CompanyScreen> createState() => _CompanyScreenState();
}

class _CompanyScreenState extends State<CompanyScreen> {
  // Separate TextEditingController for each field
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

  @override
  void dispose() {
    // Dispose all controllers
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView( // Scrollable in case of many fields
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                buildHeader(title: "إنشاء شركة جديدة"),
                buildDropdownField("نوع الشركة"),
                buildTextField("الاسم كاملاً", companyNameController),
                buildTextField("اسم المستخدم", usernameController),
                buildTextField("البريد الإلكتروني", emailController),
                buildTextField("رقم الهاتف", phoneController),
                buildTextField("كلمة المرور", passwordController),
                buildTextField("الدولة", countryController),
                buildTextField("المدينة", cityController),
                buildTextField("اللوكيشن", locationController),
                buildTextField("العنوان بالكامل", addressController),
                buildTextField("الرسالة الظاهرة على الفيشة", receiptMessageController),
                buildTextField("نبذة شاملة", descriptionController),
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
                buildTextField("رابط الفيس بوك", facebookLinkController),
                buildTextField("رابط الإنستا", instagramLinkController),
                buildTextField("رابط سناب شات", snapchatLinkController),
                buildTextField("رابط تويتر", twitterLinkController),
                buildTextField("رابط اليوتيوب", youtubeLinkController),
                buildTextField("رابط اللينكد إن", linkedinLinkController),
                buildTextField("رابط الموقع الإلكتروني", websiteLinkController),
                buildTextField("العملة", currencyController),
                SizedBox(height: 20),
                buildClientPictureContainer(title: "شعار المنشأة"),
                SizedBox(height: 20,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: CustomButtonHome(
                        cancel: false,
                        onPressed: () {
                          Fluttertoast.showToast(
                            msg: AppLocalizations.of(context)!.add_client_type_successfully.toString(),
                            backgroundColor: Colors.green.shade400,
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
}
