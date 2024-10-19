
import 'package:carbar/controller/languag_cubit/loce_cubit.dart';
import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/view/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
finishNavigate({context, screen}) {
  Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => screen), (route) => false);
}
class ActionButton extends StatelessWidget {
  final Color color;
  final String label;

  ActionButton({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      child: Text(label,style: TextStyle(color: ColorManager.white),),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
      ),
    );
  }
}


class BalanceCard extends StatelessWidget {
  final Color color;
  final String amount;
  final String imagePath;

  BalanceCard({
    required this.color,
    required this.amount,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            radius: 20.0,
            backgroundImage: AssetImage(imagePath), // استخدام نفس الصورة كصورة للـ CircleAvatar
          ),
          Text(
            amount,
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}



class BuildAdministrativeList extends StatelessWidget {
  const BuildAdministrativeList({super.key,  this.text, this.onTap, this.image});
  final String? text;
  final String? image;
  final  Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Container(
            height: 60,
            width: 60,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(8)),
              boxShadow: [
                BoxShadow(
                    offset:  Offset(0, 0),
                    color:  Color(0xff1076BB).withOpacity(0.15),spreadRadius: 2.0,
                    blurRadius: 10)
              ],
            ),
            child: image != null ? SvgPicture.asset("$image") : FlutterLogo(),
          ),
        ),
        SizedBox(height: 10,),
        Text(text ?? "....", textAlign: TextAlign.center,maxLines: 2,
          style: TextStyle(
              fontSize: 8,
              color: Color(0xff011A51),
              fontWeight: FontWeight.w700
          ),
        ),
      ],
    );
  }
}


class buildClientPictureContainer extends StatelessWidget {
  final String title;

  const buildClientPictureContainer({
    required this.title,

    super.key,
  });

  @override
  Widget build(BuildContext context)  {
    return Center(
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 10),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/SVG/images/client.svg',
                  width: 19,
                  height: 19,
                ),
                SizedBox(height: 10), // Space between image and text
                Text(
                  'Drop your image,\nor click to browse',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget buildCustomContainer({file}
    ) {
  return Padding(
    padding: const EdgeInsets.only(left: 10, bottom: 10),
    child: Container(
      width: 94,
      height: 94,
      decoration: BoxDecoration(
        color: ColorManager.white,
        border: Border.all(
            color: ColorManager.textColor,
            width: 2
        ),
      ),
      child:  Image(
        image: FileImage(file!),
        fit: BoxFit.fill,
      ),
    ),
  );
}



Widget buildDropdownField(String hintText) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: DropdownButtonFormField<String>(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: hintText,
      ),
      items: [],
      onChanged: (value) {},
    ),
  );
}


class buildHeader extends StatelessWidget {
  final String title;

  const buildHeader({
    required this.title,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.close),
          color: Colors.transparent,
          onPressed: () {
            // Close the screen
            Navigator.pop(context);
          },
        ),
        Container(
          width: MediaQuery.sizeOf(context).width * 0.6,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: ColorManager.textColor,
            ),
          ),
        ),
        IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            // Close the screen
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}

Widget buildDropdownButton({value, hint, item, onChange}) {
  return Container(
    height: 55,
    width: double.infinity,
    alignment: Alignment.center,
    padding: EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Color(0xFF000000))),
    child: DropdownButton<String>(
        dropdownColor: Colors.white,
        isExpanded: true,
        underline: Divider(
          color: Colors.white,
        ),
        value: value,
        hint: Text(
          '$hint',
          style: TextStyle(
              fontFamily: 'HeadlandOne',
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xff000000)),
        ),
        items: item,
        onChanged: onChange),
  );
}
Widget buildTextField(String labelText,
    TextEditingController controller,
    {bool isPassword = false, validator, onChange}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: TextFormField(
      controller: controller,
      validator: validator,
      onChanged: onChange,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    ),
  );
}
Widget buildTextFieldDate(
    {String? labelText, onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Container(
        height: 55,
        width: double.infinity,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Color(0xFF000000))),
        child: Text(labelText!, style: TextStyle(
            fontFamily: 'HeadlandOne',
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xff000000)),),
      ),
    ),
  );
}



Widget buildTextFieldMaxlin(String labelText, TextEditingController descriptionController, {bool isPassword = false,
  int maxLines = 1, int minLines = 1}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: TextField(
      controller:descriptionController ,
      obscureText: isPassword,
      maxLines: 5,
      minLines: 5,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
        ),
      ),
    ),
  );
}


class PrimaryButton extends StatelessWidget {
  final String label;
  final double? width;
  final double? height;

  final double? fontSize;
  final Color backgroundColor;
  final Color fontColor;
  final Widget? leading;
  final Widget? trailing;
  final bool isOutlined;
  final void Function()? onPressed;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.width,
    this.height,
    this.fontSize,
    this.backgroundColor = Colors.cyan,
    this.fontColor = Colors.white,
    this.leading,
    this.isOutlined = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: MaterialButton(
        onPressed: onPressed,
        color: backgroundColor,
        disabledColor: ColorManager.primaryColor.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: isOutlined ? const BorderSide(color: Colors.white) : BorderSide.none,
        ),
        elevation: isOutlined ? 0 : null,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leading != null) ...[
                leading!,
                SizedBox(
                  width: 2,
                ),
              ],
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  fontSize: fontSize ?? 24,
                  color: fontColor,
                ),
              ),
              if (trailing != null) ...[
                SizedBox(
                  width: 2,
                ),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}


class CustomButtonHome extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  bool? cancel = false;
  final Color? color; // Background color property
  final Color textColor; // Text color property

  CustomButtonHome({
    required this.onPressed,
    required this.title,
    this.color,
    this.cancel,
    required this.textColor ,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 41,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: (cancel == false )? ColorManager.textColor : ColorManager.white,
          side: BorderSide(color: (cancel == false )?Colors.transparent: ColorManager.textColor, width: 2), // Set border color and width here
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            color: textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}



class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;


  const CustomButton({
    required this.onPressed,
    required this.title,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height/18,
      width: MediaQuery.of(context).size.width / 1.2,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor:  ColorManager.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
              fontSize: 24, color: Colors.white,fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}


class ButtonId extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;

  const ButtonId({
    required this.onPressed,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 16,
      width: MediaQuery.of(context).size.width / 1.2,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            horizontal: 35,
            vertical: 12,
          ),
          backgroundColor: ColorManager.textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.add,
              color: Color(0xff7CB041),
            ),
          ],
        ),
      ),
    );
  }
}



class ContainerHome extends StatelessWidget {
  final String title;
  const ContainerHome({  required this.title,super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 0),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(5),
            bottomLeft: Radius.circular(5),
          ),
          color: ColorManager.primaryColor.withOpacity(0.7),
        ),
        child:  Text(
          title,
          style: TextStyle(
            color: Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}



Widget SectionCard ({
  Color? color,
  String? data1,
  var icon1,
  bool image = false,
  String? data2,
  var icon2,
  context
}) {

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 10),
    child: Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height / 16,

      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Text(data1!, style: TextStyle(color: Colors.white,
                  fontSize: 18,fontWeight: FontWeight.bold,
                )),
                SizedBox(width: 5),
                if(image == true) SvgPicture.asset(icon1),
              ],
            ),
          ),
          Container(
            width: 2,
            color: Colors.white,
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(data2!, style: TextStyle(color: Colors.white,
                    fontSize: 18,fontWeight: FontWeight.bold
                )),
                SizedBox(width: 5),
                if(image == true)SvgPicture.asset(icon2),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}



class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;

  const CustomTextField({
    required this.hintText,
    required this.controller,
    this.validator,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.blue),
        ),
        hintText: hintText,
        contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      ),
      keyboardType: hintText.contains("Email")
          ? TextInputType.emailAddress
          : TextInputType.text,
      obscureText: hintText.contains("Password"), // Adjust this if needed
      validator: validator,
    );
  }
}



navigateTo({context, screen}){
  Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => screen));
}

class DrawerWidget extends StatefulWidget {
  @override
  _DrawerWidgetState createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  String _selectedLanguage = 'English'; // القيمة الافتراضية للغة

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorManager.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.only(left: 70),
                  width: double.infinity,
                  alignment: Alignment.centerLeft,
                  child: SvgPicture.asset(
                    'assets/SVG/images/barcar logo 6.svg',
                    width: MediaQuery.of(context).size.width / 5,
                    height: MediaQuery.of(context).size.height / 8,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              AppLocalizations.of(context)!.myAccount,

              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/SVG/images/credit.svg'),
                SizedBox(width: 8),
              ],
            ),
            title: Text(
              AppLocalizations.of(context)!.credits,
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
            ),
            trailing: Text('\$0.0',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18)),
            onTap: () {
              // Navigate to Credits screen
            },
          ),
          Divider(),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/SVG/images/recept.svg'),
                SizedBox(width: 8),
              ],
            ),
            title: Text(
              AppLocalizations.of(context)!.receiptBonds,
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
            ),
            onTap: () {
              // Navigator.of(context).push(
              //     MaterialPageRoute(builder: (_) => SearchScreen
              //       (direction: 'سندات القبض',)));
            },
            trailing: Icon(Icons.arrow_forward_ios_outlined),
          ),
          Divider(),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/SVG/images/recept.svg'),
                SizedBox(width: 8),
              ],
            ),
            title: Text(
              AppLocalizations.of(context)!.exchangeBonds,
              style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
            ),
            onTap: () {
              // Navigator.of(context).push(
              //     MaterialPageRoute(builder: (_) => SearchScreen
              //       (direction: 'سندات الصرف',)));
            },
            trailing: Icon(Icons.arrow_forward_ios_outlined),
          ),
          Divider(),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset('assets/SVG/images/language.svg'),
                SizedBox(width: 8),
              ],
            ),title: Text(
            '${AppLocalizations.of(context)!.language}: '
                '${CacheHelper.sharedPreferences.getString
              (CustomerHelper.Language) == "en" ? "English" : "عربي"}',
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 18),
          ),

            trailing: IconButton(
                onPressed: _showLanguageDialog,
                icon: Icon(Icons.arrow_forward_ios_outlined)),
          ),
          Divider(),
          SwitchListTile(
            title: Text(AppLocalizations.of(context)!.notifications
            ),
            value: true, // Change according to notification setting
            onChanged: (bool value) {
              // Toggle notification setting
            },
            secondary: SvgPicture.asset('assets/SVG/images/notifications.svg'),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              AppLocalizations.of(context)!.moreActions,
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),
            ),
          ),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/SVG/images/sessionstoday.svg',
                ),
                SizedBox(width: 8),

              ],
            ),
            title: Text(AppLocalizations.of(context)!.todaySessions,style: TextStyle
              (fontWeight: FontWeight.w400,fontSize: 18),),
            trailing: Icon(Icons.arrow_forward_ios_outlined),
            onTap: (){
              // Navigator.of(context).push(
              //     MaterialPageRoute(builder: (_) => SearchScreen
              //       (direction: 'الجلسات اليوميه',)));
            },
          ),
          Divider(),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/SVG/images/Collectionsindividuals.svg',
                ),
                SizedBox(width: 8),

              ],
            ),
            title: Text(AppLocalizations.of(context)!.collectionsIndividuals,style: TextStyle
              (fontWeight: FontWeight.w400,fontSize: 15),),
            trailing: Icon(Icons.arrow_forward_ios_outlined),
            onTap: (){
              // Navigator.of(context).push(
              //     MaterialPageRoute(builder: (_) => SearchScreen
              //       (direction: 'التحصيل الودي',)));
            },
          ),
          Divider(),
          ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  'assets/SVG/images/Collectionsindividuals.svg',
                ),
                SizedBox(width: 8),

              ],
            ),
            title: Text(AppLocalizations.of(context)!.collectionsCompanies,style: TextStyle
              (fontWeight: FontWeight.w400,fontSize: 15),),
            trailing: Icon(Icons.arrow_forward_ios_outlined),
            onTap: (){
              // Navigator.of(context).push(
              //     MaterialPageRoute(builder: (_) => SearchScreen
              //       (direction: 'شركات التحصيل الودي',)));
            },
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              AppLocalizations.of(context)!.legal,
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.w700),
            ),
          ),
          Divider(),
          ListTile(
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/SVG/images/privacy.svg',
                  ),
                  SizedBox(width: 8),

                ],
              ),
              title: Text(AppLocalizations.of(context)!.privacyPolicy,style: TextStyle
                (fontWeight: FontWeight.w400,fontSize: 18),),
              trailing: IconButton(onPressed: (){

              },
                  icon: Icon(Icons.arrow_forward_ios_outlined))
          ),

          Divider(),
          ListTile(
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/SVG/images/terms.svg',
                  ),
                  SizedBox(width: 8),

                ],
              ),
              title: Text(AppLocalizations.of(context)!.termsOfUsage,style: TextStyle
                (fontWeight: FontWeight.w400,fontSize: 18),),
              trailing: IconButton(onPressed: (){

              },
                  icon: Icon(Icons.arrow_forward_ios_outlined))
          ),
          Divider(),
          ListTile(
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/SVG/images/UpdateApp.svg',
                  ),
                  SizedBox(width: 8),

                ],
              ),
              title: Text(AppLocalizations.of(context)!.updateApp,style: TextStyle
                (fontWeight: FontWeight.w400,fontSize: 18),),
              trailing: IconButton(onPressed: (){

              },
                  icon: Icon(Icons.arrow_forward_ios_outlined))
          ),
          Divider(),
          ListTile(
              leading: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/SVG/images/about.svg',
                  ),
                  SizedBox(width: 8),

                ],
              ),
              title: Text(AppLocalizations.of(context)!.aboutApp,style: TextStyle
                (fontWeight: FontWeight.w400,fontSize: 18),),
              trailing: IconButton(onPressed: (){

              },
                  icon: Icon(Icons.arrow_forward_ios_outlined))
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text(AppLocalizations.of(context)!.logout),
            onTap: () {
              CacheHelper.deleteData(key: 'token').then((v){
                finishNavigate(context: context, screen: LoginScreen());
              });
            },
          ),
          SizedBox(height: 20),
          Center(
            child: Text(
              'Version 2.2.22',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          surfaceTintColor: Colors.white,
          backgroundColor: Colors.white,
          title: Text(AppLocalizations.of(context)!.language),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<String>(
                title: Text('عربى'),
                value: "عربى",
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  context.read<LanguageCubit>().changeLanguage('عربى');
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.of(context).pop();
                },
              ),
              RadioListTile<String>(
                title: Text("en"),
                value: "en",
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  context.read<LanguageCubit>().changeLanguage('en');
                  setState(() {
                    _selectedLanguage = value!;
                  });
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
Widget buildCardOptions() {
  return Column(
    children: [
      buildCardTile('Axis Bank', '**** **** **** 8395',

          'assets/SVG/images/logos_mastercard.svg' , Colors.red),
      SizedBox(height: 8),
      buildCardTile('HDFC Bank', '**** **** **** 6246',
          'assets/SVG/images/logos_visa.svg', Colors.blue),
      SizedBox(height: 8),
      GestureDetector(
        onTap: () {
          // إضافة كارد جديد
        },
        child: Row(
          children: [
            Icon(Icons.add, color: Colors.blue),
            SizedBox(width: 8),
            Text('Add New Card', style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    ],
  );
}
Widget buildCardTile(String bankName,
    String cardNumber,
    String svgAsset,

    Color color) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 8,
          spreadRadius: 4,
        ),
      ],
    ),
    child: Row(
      children: [
        SvgPicture.asset(
          svgAsset,
          width: 32,
          height: 20,
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(bankName, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text(cardNumber),
            ],
          ),
        ),
        Radio(
          value: true,
          groupValue: true,
          onChanged: (value) {
            // تغيير الكارد المختار
          },
        ),
      ],
    ),
  );
}
Widget buildBottomSection() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('JOD 10', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          GestureDetector(
            onTap: () {
              // عرض الفاتورة المفصلة
            },
            child: Text('View detailed bill', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
      ElevatedButton(
        onPressed: () {
          // تنفيذ الدفع
        },
        child: Text('Payment'),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16), backgroundColor: Colors.blue,
        ),
      ),
    ],
  );
}
Widget buildOrderSummary() {
  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 8,
          spreadRadius: 4,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                "assets/image/unsplash_kP6knT7tjn4.png",
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Order Summary', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text('name store\nQty: 2'),
                    SizedBox(width: 40,),
                    Text('car washing'),
                  ],
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(Icons.location_pin, color: Colors.grey),
                SizedBox(width: 8),
                Text('jordan, irbid'),
              ],
            ),
            Text('JOD 10', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    ),
  );
}
Widget buildCustomButton({
  required String text,
  required Color backgroundColor,
  required VoidCallback onPressed,
}) {
  return ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      padding: EdgeInsets.symmetric(vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
    child: Center(
      child: Text(
        text,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    ),
  );
}



// Widget buildDrawerListTile(
//     BuildContext context,
//     String title,
//     String leadingIconPath, {
//       String? trailingText,
//       IconData? trailingIcon,
//       FontWeight fontWeight = FontWeight.w400,
//       double fontSize = 18,
//       FontWeight trailingFontWeight = FontWeight.w400,
//     }) {
//   return ListTile(
//     leading: Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         SvgPicture.asset(leadingIconPath),
//         SizedBox(width: 8),
//       ],
//     ),
//     title: Text(
//       title,
//       style: TextStyle(fontWeight: fontWeight, fontSize: fontSize),
//     ),
//     trailing: trailingText != null
//         ? Text(
//       trailingText,
//       style: TextStyle(
//         fontWeight: trailingFontWeight,
//         fontSize: fontSize,
//       ),
//     )
//         : trailingIcon != null
//         ? IconButton(
//       onPressed: () {},
//       icon: Icon(trailingIcon),
//     )
//         : null,
//     onTap: () {
//       // Add your onTap functionality here
//     },
//   );
// }
//
// Widget buildDrawerItem(BuildContext context, String title,
//     {double fontSize = 18, bool isBold = false, EdgeInsets? padding}) {
//   return Padding(
//     padding: padding ?? const EdgeInsets.only(left: 20),
//     child: Text(
//       title,
//       style: TextStyle(
//         fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
//         fontSize: fontSize,
//       ),
//     ),
//   );
// }
//
// Widget buildDrawerSectionHeader(String title) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 16.0),
//     child: Text(
//       title,
//       style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
//     ),
//   );
// }


