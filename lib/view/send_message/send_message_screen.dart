import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SendMessageScreen extends StatefulWidget {
  @override
  State<SendMessageScreen> createState() => _SendMessageScreenState();
}

class _SendMessageScreenState extends State<SendMessageScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  @override
  void dispose() {
    // Dispose controllers to free resources
    fullNameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    // Implement your sending message logic here
    String fullName = fullNameController.text;
    String email = emailController.text;
    String message = messageController.text;

    // Add your send logic (e.g., API call)

    // Clear fields after sending
    fullNameController.clear();
    emailController.clear();
    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close, color: Colors.black),
          onPressed: () {
            // Close button functionality
            Navigator.of(context).pop();
          },
        ),
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.sendMessage, // Localized string
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.blue,
              child: Text(
                AppLocalizations.of(context)!.my,
                style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 50),
            buildTextField(AppLocalizations.of(context)!.fullName, fullNameController),
            buildTextField(AppLocalizations.of(context)!.yourEmail, emailController),
            buildTextFieldMaxlin(AppLocalizations.of(context)!.yourMessage, messageController),
            Spacer(),
            buildCustomButton(
              text: AppLocalizations.of(context)!.sendMessage,
              backgroundColor: ColorManager.blue,
              onPressed: _sendMessage,
            ),
          ],
        ),
      ),
    );
  }
}
