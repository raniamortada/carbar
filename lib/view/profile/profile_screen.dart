import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.profile,  // Assuming "profile" is the key for localization
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: TextButton(
              onPressed: () {
                // Edit button action
              },
              child: Text(
                AppLocalizations.of(context)!.edit, // Assuming "edit" is the key for localization
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ),
        ],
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
                      'assets/image/Ellipse 2.3.png', // Replace with actual image path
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
              'Ryo Alif Ramadhan',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'mail@mail.com',  // Example email, replace with actual data
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.only(left: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppLocalizations.of(context)!.about, // Assuming "about" is the key for localization
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  _buildInfoRow("${AppLocalizations.of(context)!.fullName}", 'Ryo Alif Ramadhan'),
                  _buildInfoRow("${AppLocalizations.of(context)!.email}", 'ryoalif1998@gmail.com'),
                  _buildInfoRow("${AppLocalizations.of(context)!.phoneNumber}", '00962 000000000'),
                  _buildInfoRow("${AppLocalizations.of(context)!.location}", 'Jordan - Irbid - 21110'),
                ],
              ),
            ),
            Spacer(),
            buildCustomButton(
              text: AppLocalizations.of(context)!.deleteAccount, // Assuming "deleteAccount" is the key for localization
              backgroundColor: ColorManager.red,
              onPressed: () {},
            ),
            SizedBox(height: 16),
            GestureDetector(
              onTap: () {
                // Forgot password action
              },
              child: Text(
                AppLocalizations.of(context)!.forgotPassword, // Assuming "forgotPassword" is the key for localization
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
