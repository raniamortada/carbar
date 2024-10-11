
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:carbar/view/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class UpdatePasswordScreen extends StatefulWidget {
  var email;
  UpdatePasswordScreen(@required this.email);

  @override
  State<UpdatePasswordScreen> createState() => _UpdatePasswordScreenState();
}

class _UpdatePasswordScreenState extends State<UpdatePasswordScreen> {
  final formKey = GlobalKey<FormState>();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: ColorManager.white,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                SvgPicture.asset(
                  'assets/SVG/images/forget_password_image.svg',
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 50),
                Text(
                  AppLocalizations.of(context)!.updatePassword,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  AppLocalizations.of(context)!.setNewPasswordForYourAccount,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 70),
                CustomTextField(
                  hintText: AppLocalizations.of(context)!.newPassword,
                  controller: newPasswordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.pleaseEnterYourNewPassword;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  hintText: AppLocalizations.of(context)!.reEnterPassword,
                  controller: confirmPasswordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.pleaseReEnterYourPassword;
                    }
                    if (value != newPasswordController.text) {
                      return AppLocalizations.of(context)!.passwordsDoNotMatch;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 80),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {

                        CacheHelper.deleteData(key: 'reset-token').then((v) {
                          finishNavigate(context: context, screen: LoginScreen());
                        });
                      }
                    },
                    title: AppLocalizations.of(context)!.save,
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
