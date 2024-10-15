import 'package:carbar/controller/expense_cubit/cubit.dart';
import 'package:carbar/controller/expense_cubit/state.dart';
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CreateNewTypeExpense extends StatefulWidget {
  @override
  State<CreateNewTypeExpense> createState() => _CreateNewTypeExpenseState();
}

class _CreateNewTypeExpenseState extends State<CreateNewTypeExpense> {
  final TextEditingController adjectiveController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (context)=> ExpenseCubit(),
      child: BlocConsumer<ExpenseCubit, ExpenseState>(
        listener: (context, state){
          if(state is AddExpenseTypeSuccessState){
            Fluttertoast.showToast(
                msg: "${AppLocalizations.of(context)!.add_successfully.toString()}",
                backgroundColor: Colors.green.shade400);
          }
        },
        builder: (context, state){
          if(state is AddExpenseTypeLoadingState){
            return Scaffold(
              body: Center(child: CircularProgressIndicator(),),
            );
          }else{
            return SafeArea(
              child: Scaffold(
                backgroundColor: ColorManager.white,
                body: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      buildHeader(title: AppLocalizations.of(context)!.createNewExpense),
                      Expanded(
                        child: ListView(
                          children: [
                            buildTextField(AppLocalizations.of(context)!.expenseName, adjectiveController),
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
                            SizedBox(height: 50),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: CustomButtonHome(
                                    cancel: false,
                                    onPressed: () {
                                      ExpenseCubit.get(context).postExpenseType(
                                        name: adjectiveController.text,
                                        note:(descriptionController.text.isNotEmpty)? descriptionController.text : null,
                                      );
                                    },
                                    title: AppLocalizations.of(context)!.save,
                                    color: ColorManager.textColor,
                                    textColor: ColorManager.white,
                                  ),
                                ),
                                SizedBox(width: 20,),
                                Expanded(
                                  child: CustomButtonHome(
                                    onPressed: () {Navigator.pop(context);},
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
