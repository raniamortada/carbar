import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AddNewCardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            // Add back functionality here
            Navigator.pop(context);
          },
        ),
        title: Text(AppLocalizations.of(context)!.paymentOptions),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppLocalizations.of(context)!.selectDate, style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: '12/12/2024',
                ),
              ),
              SizedBox(height: 20),

              Text(AppLocalizations.of(context)!.orderSummary, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              buildOrderSummary(),
              SizedBox(height: 10),


              Text(AppLocalizations.of(context)!.addNewCard, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),

              Text(AppLocalizations.of(context)!.cardNumber),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: AppLocalizations.of(context)!.enterYour12DigitCardNumber,
                ),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(AppLocalizations.of(context)!.validThru),
                        SizedBox(height: 8),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                hint: Text(AppLocalizations.of(context)!.month),
                                items: List.generate(12, (index) {
                                  return DropdownMenuItem(
                                    child: Text('${index + 1}'),
                                    value: '${index + 1}',
                                  );
                                }),
                                onChanged: (value) {},
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                hint: Text(AppLocalizations.of(context)!.year),
                                items: List.generate(10, (index) {
                                  return DropdownMenuItem(
                                    child: Text('${2024 + index}'),
                                    value: '${2024 + index}',
                                  );
                                }),
                                onChanged: (value) {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppLocalizations.of(context)!.cvv),
                        SizedBox(height: 8),
                        TextField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            suffixIcon: Icon(Icons.visibility_off),
                            hintText: AppLocalizations.of(context)!.cvv,
                          ),
                          obscureText: true,
                          keyboardType: TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              Text(AppLocalizations.of(context)!.cardHolderName),
              SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  hintText: AppLocalizations.of(context)!.nameOnCard,
                ),
              ),
              SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: buildCustomButton(
                  text: AppLocalizations.of(context)!.saveAndProceed,
                  backgroundColor: ColorManager.blue,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
