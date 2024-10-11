
import 'package:carbar/utills/colors.dart';
import 'package:csc_picker/csc_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    TextEditingController millNameController = TextEditingController();
    TextEditingController userNameController = TextEditingController();
    TextEditingController emailAddressController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();
    TextEditingController phoneNumberController = TextEditingController();
    TextEditingController commercialRegisterController = TextEditingController();
    String? countryName;
    String? selectType;
    var countryValue;
    var cityValue;
    var stateValue;

    List type = [
      {"name": "${AppLocalizations.of(context)!.individual}", "value": "individual"},
      {"name": "${AppLocalizations.of(context)!.company}", "value": "company"}
    ];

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
                controller: millNameController,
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
                controller: userNameController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.userName,
                  suffixIcon: const Icon(Icons.person),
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
              SizedBox(height: 10),
              TextFormField(
                controller: confirmPasswordController,
                decoration: InputDecoration(
                  labelText: AppLocalizations.of(context)!.confirmPassword,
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
              const SizedBox(height: 10),
              TextFormField(
                controller: commercialRegisterController,
                decoration: InputDecoration(
                  labelText: 'Commercial Register',
                  border: UnderlineInputBorder(
                    borderSide: BorderSide(color: ColorManager.primaryColor),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 10.0),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 10),
              SizedBox(height: 12),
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
                  value: selectType,
                  hint: Text(
                    "${AppLocalizations.of(context)!.type}",
                    style: TextStyle(
                        fontFamily: 'HeadlandOne',
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff000000)),
                  ),
                  items: type.map((value) {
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
                      selectType = value;
                      print(selectType);
                    });
                  },
                ),
              ),
              SizedBox(height: 12),
              CSCPicker(
                showStates: true,
                showCities: true,
                flagState: CountryFlag.ENABLE,
                dropdownDecoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: Colors.white,
                    border: Border.all(color: Colors.black54, width: 1)),
                disabledDropdownDecoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    color: Colors.grey.shade300,
                    border: Border.all(color: Colors.grey.shade300, width: 1)),
                countrySearchPlaceholder: "${AppLocalizations.of(context)!.country}",
                stateSearchPlaceholder: "${AppLocalizations.of(context)!.state}",
                citySearchPlaceholder: "${AppLocalizations.of(context)!.city}",
                countryDropdownLabel: "*${AppLocalizations.of(context)!.country}",
                stateDropdownLabel: "*${AppLocalizations.of(context)!.state}",
                cityDropdownLabel: "*${AppLocalizations.of(context)!.city}",
                selectedItemStyle: TextStyle(color: Colors.black, fontSize: 14),
                dropdownHeadingStyle: TextStyle(
                    color: Colors.black, fontSize: 17, fontWeight: FontWeight.bold),
                dropdownItemStyle: TextStyle(color: Colors.black, fontSize: 14),
                dropdownDialogRadius: 10.0,
                searchBarRadius: 10.0,
                onCountryChanged: (value) {
                  setState(() {
                    countryValue = value;
                    print('countryValue -> ${countryValue}');
                  });
                },
                onStateChanged: (value) {
                  setState(() {
                    stateValue = value;
                    print('stateValue -> ${stateValue}');
                  });
                },
                onCityChanged: (value) {
                  setState(() {
                    cityValue = value;
                    print('cityValue -> ${cityValue}');
                  });
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (emailAddressController.text.isEmpty ||
                      userNameController.text.isEmpty ||
                      emailAddressController.text.isEmpty ||
                      passwordController.text.isEmpty ||
                      confirmPasswordController.text.isEmpty ||
                      phoneNumberController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(AppLocalizations.of(context)!.enterDataRegisteration)));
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
}
