
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorManager.white,
        iconTheme: IconThemeData(color: ColorManager.primaryColor),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                SvgPicture.asset(
                  'assets/SVG/images/forget_password_image.svg',
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 50),
                Text(
                  AppLocalizations.of(context)!.forgotpassword,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context)!.enterYourEmailAddressAndWeWillSendYouLinkToResetYourPassword,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 100),
                CustomTextField(
                  hintText: AppLocalizations.of(context)!.youremail,
                  controller: emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.pleaseEnterYourEmail;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 80),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    onPressed: () {
                      if (formKey.currentState?.validate() ?? false) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(AppLocalizations.of(context)!.linkSentSuccessfully),
                          // content: Text(AppLocalizations.of(context)!
                          //     .linkSentSuccessfully),
                        ));
                        // Navigator.of(context).push(MaterialPageRoute(
                        //     builder: (_) =>
                        //         EnterScreen(email: emailController.text)));
                      }
                    },
                    title: AppLocalizations.of(context)!.next,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
