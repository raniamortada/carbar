
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PartnersAndContributors extends StatefulWidget {
  @override
  State<PartnersAndContributors> createState() => _PartnersAndContributorsState();
}

class _PartnersAndContributorsState extends State<PartnersAndContributors> {
  final TextEditingController adjectiveController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                buildHeader(title: AppLocalizations.of(context)!.partnersContributors),
                Expanded(
                  child: ListView(
                    children: [
                      buildDropdownField(AppLocalizations.of(context)!.contributorName),
                      buildTextField(AppLocalizations.of(context)!.phoneNumber, adjectiveController),
                      buildTextField(AppLocalizations.of(context)!.email, adjectiveController),
                      buildDropdownField(AppLocalizations.of(context)!.investmentAmount),
                      buildTextField(AppLocalizations.of(context)!.investmentRatio, adjectiveController),

                      SizedBox(height: 20),
                      Text(
                        AppLocalizations.of(context)!.addAllNotes,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      buildTextFieldMaxlin(AppLocalizations.of(context)!.description, descriptionController),
                      SizedBox(height: 40),
                      buildClientPictureContainer(title: AppLocalizations.of(context)!.investorImage),
                      SizedBox(height: 20),
                      ButtonId(onPressed: () {}, title: AppLocalizations.of(context)!.addIDPhoto),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          buildCustomContainer(),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButtonHome(
                      onPressed: () {
                        // العملية المحلية فقط (بدون استدعاء API)
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Scaffold()),
                        );
                      },
                      title: AppLocalizations.of(context)!.save,
                      color: ColorManager.textColor,
                      textColor: ColorManager.white,
                    ),
                    CustomButtonHome(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      title: AppLocalizations.of(context)!.cancel,
                      color: ColorManager.white,
                      textColor: ColorManager.textColor,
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
}
