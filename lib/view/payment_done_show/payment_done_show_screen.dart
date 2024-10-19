import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PaymentDoneShowScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.paymentDetails),
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 2,
                blurRadius: 10,
              ),
            ],
          ),
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.paymentTotal,
                      style: TextStyle(color: Colors.grey),
                    ),
                    Text(
                      '\$12.00',
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              Divider(),
              buildDetailRow(
                AppLocalizations.of(context)!.date,
                '12 / 12 / 2021',
              ),
              buildDetailRow(
                AppLocalizations.of(context)!.details,
                'car washing',
              ),
              buildDetailRow(
                AppLocalizations.of(context)!.referenceNumber,
                'A06453826151',
              ),
              buildDetailRow(
                AppLocalizations.of(context)!.account,
                'Mike Wazowsky',
              ),
              Divider(),
              buildDetailRow(
                AppLocalizations.of(context)!.totalPayment,
                '\$11.00',
              ),
              buildDetailRow(
                AppLocalizations.of(context)!.discount,
                '\$1.00',
              ),
              SizedBox(height: 10),
              Text(
                AppLocalizations.of(context)!.total,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                '\$10.00',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              Spacer(),
              buildCustomButton(
                text: AppLocalizations.of(context)!.backToHomepage,
                backgroundColor: ColorManager.blue,
                onPressed: () {
                  // Navigate to homepage or desired action
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(color: Colors.grey)),
          Text(value, style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
