import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MyBookingScreen extends StatelessWidget {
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
          },
        ),
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.myBooking,
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 20),
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.blue,
            child: Text(
              AppLocalizations.of(context)!.initials,
              style: TextStyle(
                fontSize: 30,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 50),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 10,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                BookingItem(
                  title: AppLocalizations.of(context)!.amgWorld,
                  date: '22/12/2024',
                  price: '\$22',
                ),
                BookingItem(
                  title: AppLocalizations.of(context)!.dubaiWorld,
                  date: '12/12/2024',
                  price: '\$13',
                ),
                BookingItem(
                  title: AppLocalizations.of(context)!.dubaiTravel,
                  date: '12/12/2023',
                  price: '\$55',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BookingItem extends StatelessWidget {
  final String title;
  final String date;
  final String price;

  BookingItem({required this.title, required this.date, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            date,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            price,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
