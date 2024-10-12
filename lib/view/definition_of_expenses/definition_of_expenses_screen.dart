
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DefinitionOfExpensesScreen extends StatefulWidget {
  const DefinitionOfExpensesScreen({super.key});

  @override
  State<DefinitionOfExpensesScreen> createState() => _DefinitionOfExpensesScreenState();
}

class _DefinitionOfExpensesScreenState extends State<DefinitionOfExpensesScreen> {
  final TextEditingController adjectiveController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              buildHeader(title: AppLocalizations.of(context)!.definitionOfExpenses),
              SizedBox(height: 40),
              buildTextField(AppLocalizations.of(context)!.typesClient, adjectiveController),
              SizedBox(height: 20),
              Center(
                child: Column(
                  children: [
                    Text(AppLocalizations.of(context)!.addAllNotes,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: ColorManager.textColor,
                      ),
                    ),
                  ],
                ),
              ),
              buildTextFieldMaxlin(AppLocalizations.of(context)!.description, descriptionController),
              SizedBox(height: 50),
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
    );
  }
}
