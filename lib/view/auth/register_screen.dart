import 'package:flutter/material.dart';
import 'package:carbar/controller/auth_cubit/cubit.dart';
import 'package:carbar/controller/auth_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController nameController = TextEditingController();
    TextEditingController emailAddressController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController phoneNumberController = TextEditingController();
    String? selectRole;
    return BlocProvider(create: (context)=> AuthCubit(),
    child: BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state){
        if(AuthCubit.get(context).registerModel!.message != AppLocalizations.of(context)!.adminCreatedSuccessfully){
          Fluttertoast.showToast(
            msg: "${AuthCubit.get(context).registerModel!.message}",
            backgroundColor: Colors.red.shade400,
          );
        }
        if(state is RegisterSuccessState){
          Fluttertoast.showToast(
            msg: AppLocalizations.of(context)!.registerSuccessfully,
            backgroundColor: Colors.green,
          );
          finishNavigate(
            context: context,
            screen: LoginScreen()
          );
        }
      },
      builder: (context, state){
        List selectListRole = [
          {
            "name" : "Owner",
            "value" : "owner"
          },
        ];
        if(state is RegisterLoadingState){
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }else{
         return Scaffold(
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.newRegistration,
                      style: TextStyle(fontSize: 20),
                    ),
                    const SizedBox(height: 10),
                    SvgPicture.asset(
                      'assets/SVG/images/sign_in_image.svg',
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 10),
                    Text(AppLocalizations.of(context)!.createYourProfile),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(Icons.info),
                        Text(AppLocalizations.of(context)!.mainInformation),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: nameController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.millName,
                        suffixIcon: const Icon(Icons.business),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: ColorManager.primaryColor),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: emailAddressController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.emailAddress,
                        suffixIcon: const Icon(Icons.email),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: ColorManager.primaryColor),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.password,
                        suffixIcon: const Icon(Icons.lock),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: ColorManager.primaryColor),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: phoneNumberController,
                      decoration: InputDecoration(
                        labelText: AppLocalizations.of(context)!.phoneNumber,
                        suffixIcon: const Icon(Icons.phone),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: ColorManager.primaryColor),
                        ),
                        contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 55,
                      width: double.infinity,
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Colors.white,
                          border: Border.all(color: Colors.black54, width: 1)),
                      child: DropdownButton<String>(
                        dropdownColor: Colors.white,
                        isExpanded: true,
                        underline: Divider(color: Colors.white),
                        value: selectRole,
                        hint: Text("${AppLocalizations.of(context)!.type}",
                          style: TextStyle(
                              fontFamily: 'HeadlandOne',
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color(0xff000000)),
                        ),
                        items: selectListRole.map((value) {
                          return DropdownMenuItem(
                            value: value['value'].toString(),
                            child: Text(
                              value['name'].toString(),
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff000000).withOpacity(0.74)),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectRole = value;
                            print(selectRole);
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (emailAddressController.text.isEmpty ||
                            emailAddressController.text.isEmpty ||
                            passwordController.text.isEmpty ||
                            selectRole == null ||
                            phoneNumberController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(AppLocalizations.of(context)!.enterDataRegisteration)));
                        }else{
                          AuthCubit.get(context).register(
                            name: nameController.text,
                            email: emailAddressController.text,
                            password: passwordController.text,
                            phone: phoneNumberController.text,
                            role: selectRole.toString()
                          );
                        }
                      },
                      child: Text(AppLocalizations.of(context)!.register),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(AppLocalizations.of(context)!.iHaveAccount),
                        TextButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacement(MaterialPageRoute(
                                  builder: (_) => LoginScreen()));
                            },
                            child: Text(AppLocalizations.of(context)!.login)),
                      ],
                    ),
                  ],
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
