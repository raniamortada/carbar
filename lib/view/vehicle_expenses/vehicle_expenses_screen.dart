import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VehicleExpensesScreen extends StatefulWidget {
  const VehicleExpensesScreen({super.key});

  @override
  State<VehicleExpensesScreen> createState() => _VehicleExpensesScreenState();
}

class _VehicleExpensesScreenState extends State<VehicleExpensesScreen> {
  final TextEditingController payeeController = TextEditingController();
  final TextEditingController carNumberController = TextEditingController();
  final TextEditingController carTypeController = TextEditingController();
  final TextEditingController driverNameController = TextEditingController();
  final TextEditingController totalPriceController = TextEditingController();
  final TextEditingController paidAmountController = TextEditingController();
  final TextEditingController remainingAmountController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  @override
  void dispose() {
    // Disposing of all controllers to avoid memory leaks
    payeeController.dispose();
    carNumberController.dispose();
    carTypeController.dispose();
    driverNameController.dispose();
    totalPriceController.dispose();
    paidAmountController.dispose();
    remainingAmountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: ColorManager.white,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    buildHeader(title: AppLocalizations.of(context)!.vehicleExpenses),
                    SizedBox(height: 40),
                    buildDropdownField(AppLocalizations.of(context)!.chooseExpense),
                    buildTextField(AppLocalizations.of(context)!.payeeName, payeeController),
                    buildTextField(AppLocalizations.of(context)!.carNumber, carNumberController),
                    buildTextField(AppLocalizations.of(context)!.carType, carTypeController),
                    buildTextField(AppLocalizations.of(context)!.driverName, driverNameController),
                    buildTextField(AppLocalizations.of(context)!.totalPrice, totalPriceController),
                    buildTextField(AppLocalizations.of(context)!.paidAmount, paidAmountController),
                    buildTextField(AppLocalizations.of(context)!.remainingAmount, remainingAmountController),
                    SizedBox(height: 20),
                    Center(
                      child: Column(
                        children: [
                          Text(
                            AppLocalizations.of(context)!.addAllNotes,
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
                    ButtonId(onPressed: () {
                      // Handle the button press for adding ID photo
                    }, title: AppLocalizations.of(context)!.addIDPhoto),
                   // buildCustomContainer() // Ensure this method is implemented properly
                  ],
                ),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: CustomButtonHome(
                      cancel: false,
                      onPressed: () {
                        Fluttertoast.showToast(
                          msg: AppLocalizations.of(context)!.addClientTypeSuccessfully,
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
