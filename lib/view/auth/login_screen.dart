
import 'package:carbar/controller/auth_cubit/cubit.dart';
import 'package:carbar/controller/auth_cubit/state.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/view/auth/forgot_password_screen.dart';
import 'package:carbar/view/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  bool _obscureText = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=> AuthCubit(),
    child: BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state){
        if(AuthCubit.get(context).loginModel!.message != "login client successfully"){
          Fluttertoast.showToast(
            msg: "${AuthCubit.get(context).loginModel!.message}",
            backgroundColor: Colors.red.shade400,
          );
        }
        if (state is LoginSuccessState) {
          Fluttertoast.showToast(
            msg: "Login_Successfully",
            backgroundColor: Colors.green,
          );
          if(AuthCubit.get(context).loginModel != null){
            CacheHelper.setString(
                key: 'token', value: AuthCubit.get(context).loginModel!.token)
                .then((v) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(AppLocalizations.of(context)!.loginSuccessfully)));
              // Navigator.of(context).pushReplacement(
              //     MaterialPageRoute(builder: (_) => const HomeScreen()));
            });
          }
        }
      },
      builder: (context, state){
        if(state is LoginLoadingState){
          return Scaffold(
            body: Center(child: CircularProgressIndicator(),),
          );
        }else{
          return Scaffold(
            backgroundColor: Colors.white,
            body: Padding(
              padding: const EdgeInsets.only(
                left: 24,
                right: 24,
                top: 100,
              ),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        AppLocalizations.of(context)!.welcome,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[900],
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 20,
                      ),
                      SvgPicture.asset(
                        'assets/SVG/images/sign_in_image.svg',
                        fit: BoxFit.cover,
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 20,
                      ),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000).withOpacity(0.47)),
                          labelText: AppLocalizations.of(context)!.email,
                          suffixIcon: const Icon(Icons.email_outlined),
                          border: const UnderlineInputBorder(),
                          contentPadding: const EdgeInsets.symmetric(vertical: 0.0),
                        ),
                        keyboardType: TextInputType.emailAddress,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.enterYourEmail;
                          }
                          final emailRegExp = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                          if (!emailRegExp.hasMatch(value)) {
                            return AppLocalizations.of(context)!.enterValidEmail;
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 30,
                      ),
                      TextFormField(
                        controller: passwordController,
                        obscureText: _obscureText,
                        decoration: InputDecoration(
                          labelStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000).withOpacity(0.47)),
                          labelText: AppLocalizations.of(context)!.password,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureText
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: ColorManager.primaryColor,
                            ),
                            onPressed: _togglePasswordVisibility,
                          ),
                          border: const UnderlineInputBorder(),
                          contentPadding: const EdgeInsets.symmetric(vertical: 0.0),
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return AppLocalizations.of(context)!.enterYour;
                          }
                          if (value.length < 6) {
                            return AppLocalizations.of(context)!.characters;
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 30,
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ForgotPasswordScreen()),
                            );
                          },
                          child: Text(
                            AppLocalizations.of(context)!.forgotPassword,
                            style: TextStyle(
                                color: ColorManager.primaryColor, fontSize: 11),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 30,
                      ),
                      ElevatedButton(
                        onPressed: () {
                          if (formKey.currentState?.validate() ?? false) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => HomeScreen()),
                            );
                           // AuthCubit.get(context).login(
                           //   email: emailController.text,
                           //   password: passwordController.text
                           // );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 51),
                          backgroundColor: ColorManager.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.login,
                          style: TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 30,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)!.donHaveAccount,
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontFamily: 'Myriad Pro',
                                fontWeight: FontWeight.w400),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(MaterialPageRoute(
                                  builder: (_) => RegisterScreen()));
                            },
                            child: Text(
                              AppLocalizations.of(context)!.signUp,
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: 'Myriad Pro',
                                color: const Color(0xFFAB7F3B),
                                fontWeight: FontWeight.bold,
                              ),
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
}
