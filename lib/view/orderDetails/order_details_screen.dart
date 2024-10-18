import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OrderDetailsScreen extends StatefulWidget {
  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildHeader(AppLocalizations.of(context)!.orderDetails),
              buildCompanyInfoSection(),
              Divider(height: 30),
              buildTimeAndAccountingRow(),
              buildBookingDetailsSection(),
              SizedBox(height: 20),
              buildNotesSection(),
              SizedBox(height: 20),
              buildStatusAndButtons(),
              SizedBox(height: 20),
              buildBarcodeSection(),
              buildBottomButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        title,
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildCompanyInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(
          'assets/SVG/images/order.svg',
          width: 50,
          height: 30,
        ),
        Text(
          AppLocalizations.of(context)!.companyName, // Example localization key
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 5),
        buildInfoRow('assets/SVG/images/customer-headset-help-phone-support (1).svg', AppLocalizations.of(context)!.companyPhone),
        buildInfoRow('assets/SVG/images/edit-write.svg', AppLocalizations.of(context)!.companyEmail),
        buildInfoRow('assets/SVG/images/user-check.svg', AppLocalizations.of(context)!.clientName),
        buildInfoRow('assets/SVG/images/location pin.svg', AppLocalizations.of(context)!.location),
        buildInfoRow('assets/SVG/images/time.svg', AppLocalizations.of(context)!.dateAndTime),
        buildInfoRow('assets/SVG/images/customer-headphonessuuport.svg', AppLocalizations.of(context)!.clientPhone),
      ],
    );
  }

  Widget buildInfoRow(String svgPath, String label) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              svgPath,
              width: 14,
              height: 14,
            ),
            SizedBox(width: 5),
            Text(label),
          ],
        ),
      ],
    );
  }

  Widget buildTimeAndAccountingRow() {
    return Row(
      children: [
        SvgPicture.asset(
          'assets/SVG/images/time.svg',
          width: 14,
          height: 14,
        ),
        SizedBox(width: 5),
        Text(AppLocalizations.of(context)!.dateAndTime),
        Spacer(),
        SvgPicture.asset(
          'assets/SVG/images/time.svg',
          width: 14,
          height: 14,
        ),
        SizedBox(width: 5),
        Text(AppLocalizations.of(context)!.accountingNumber),
      ],
    );
  }

  Widget buildBookingDetailsSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 20,
                child: Text('12'),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              SizedBox(width: 10),
            ],
          ),
          SizedBox(height: 5),
          Text(AppLocalizations.of(context)!.bookingTime, style: TextStyle(color: Colors.grey)),
          Text('12:12:12 am - 12-12-12 pm'),
          SizedBox(height: 15),
          buildAccountingDetails(),
        ],
      ),
    );
  }

  Widget buildAccountingDetails() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            buildInfoRow('assets/SVG/images/acoubth.svg', AppLocalizations.of(context)!.totalAccount),
            buildInfoRow('assets/SVG/images/discounts.svg', AppLocalizations.of(context)!.discounts),
            buildInfoRow('assets/SVG/images/discounts.svg', AppLocalizations.of(context)!.amountRequired),
          ],
        ),
        Column(
          children: [
            buildInfoRow('assets/SVG/images/jod.svg', '12 jod'),
            buildInfoRow('assets/SVG/images/jod.svg', '10 jod'),
            buildInfoRow('assets/SVG/images/jod.svg', '2 jod'),
          ],
        ),
      ],
    );
  }

  Widget buildNotesSection() {
    return Container(
      width: double.infinity,
      height: 100,
      color: Colors.grey.shade200,
      child: Center(
        child: Text(
          AppLocalizations.of(context)!.customerNotes, // Example localization key
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
      ),
    );
  }

  Widget buildStatusAndButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            buildInfoRow('assets/SVG/images/speaker-transmit.svg', AppLocalizations.of(context)!.orderStatus),
            SizedBox(height: 20),
            buildInfoRow('assets/SVG/images/interface-time-clock-square-.svg', AppLocalizations.of(context)!.waitingClients),
          ],
        ),
        Column(
          children: [
            CustomButtonHome(
              onPressed: () {},
              title: AppLocalizations.of(context)!.inProgress,
              textColor: ColorManager.textColor,
            ),
            SizedBox(height: 10),
            CustomButtonHome(
              onPressed: () {},
              title: "10 ${AppLocalizations.of(context)!.client}",
              textColor: ColorManager.textColor,
            ),
          ],
        ),
      ],
    );
  }

  Widget buildBarcodeSection() {
    return Container(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text(AppLocalizations.of(context)!.scanThisCode, style: TextStyle(color: Colors.blue)),
          SizedBox(height: 10),
          Image.asset('assets/image/code.png', height: 80), // Replace with barcode image
          SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.pleaseDoNotEmbarrass,
            textAlign: TextAlign.center,
          ),
          Text(
            AppLocalizations.of(context)!.thankYou,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            AppLocalizations.of(context)!.companyPhoneNumber,
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget buildBottomButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: CustomButtonHome(
            cancel: false,
            onPressed: () {},
            title: AppLocalizations.of(context)!.printReceipt,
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
            title: AppLocalizations.of(context)!.homePage,
            cancel: true,
            color: ColorManager.white,
            textColor: ColorManager.textColor,
          ),
        ),
      ],
    );
  }
}
