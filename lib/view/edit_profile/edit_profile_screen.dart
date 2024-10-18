import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EditProfileScreen extends StatefulWidget {
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController companyNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.editProfile,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage(
                      'assets/image/Ellipse 2.3.png', // Replace with actual image URL
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.blue,
                      child: Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Text(
              'Ryo alif ramadhan', // يمكن أيضًا ترجمة هذا النص إذا كان مدعومًا في ملفات الترجمة
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'mail@mail.com', // يمكن أيضًا ترجمة هذا النص إذا كان مدعومًا في ملفات الترجمة
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24),
            buildTextField(AppLocalizations.of(context)!.fullName, companyNameController),
            buildTextField(AppLocalizations.of(context)!.location, companyNameController),
            buildTextField("00962 000000000", companyNameController),
            buildTextField(AppLocalizations.of(context)!.email, companyNameController), // ترجمة البريد الإلكتروني

            Spacer(),
            buildCustomButton(
              text: AppLocalizations.of(context)!.save,
              backgroundColor: ColorManager.orang,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
