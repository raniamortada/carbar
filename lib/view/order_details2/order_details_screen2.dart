import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OrderDetailsScreen2 extends StatefulWidget {
  @override
  State<OrderDetailsScreen2> createState() => _OrderDetailsScreen2State();
}

class _OrderDetailsScreen2State extends State<OrderDetailsScreen2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildHeader(title: AppLocalizations.of(context)!.orderDetails),
              Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        'assets/SVG/images/order.svg',
                        width: 50,
                        height: 30,
                      ),
                      Text(AppLocalizations.of(context)!.businessName, style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/SVG/images/customer-headset-help-phone-support (1).svg',
                                width: 14,
                                height: 14,
                              ),
                              SizedBox(width: 5),
                              Text(AppLocalizations.of(context)!.companyPhoneNumber),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/edit-write.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text(AppLocalizations.of(context)!.email),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 37),
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/user-check.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text(AppLocalizations.of(context)!.clientName),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/SVG/images/location pin.svg',
                                width: 14,
                                height: 14,
                              ),
                              SizedBox(width: 5),
                              Text(AppLocalizations.of(context)!.location),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/SVG/images/time.svg',
                                width: 14,
                                height: 14,
                              ),
                              SizedBox(width: 5),
                              Text(AppLocalizations.of(context)!.dateTime),
                            ],
                          ),
                          Row(
                            children: [
                              SvgPicture.asset(
                                'assets/SVG/images/customer-headphonessuuport.svg',
                                width: 14,
                                height: 14,
                              ),
                              SizedBox(width: 5),
                              Text(AppLocalizations.of(context)!.clientPhone),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Divider(height: 30),

              Row(
                children: [
                  SvgPicture.asset(
                    'assets/SVG/images/time.svg',
                    width: 14,
                    height: 14,
                  ),
                  SizedBox(width: 5),
                  Text(AppLocalizations.of(context)!.dateTime),
                  SizedBox(width: 140,),
                  SvgPicture.asset(
                    'assets/SVG/images/time.svg',
                    width: 14,
                    height: 14,
                  ),
                  SizedBox(width: 5),
                  Text(AppLocalizations.of(context)!.accountNumber),
                ],
              ),
              Container(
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
                    SizedBox(height: 5,),
                    Text(AppLocalizations.of(context)!.bookingTime, style: TextStyle(color: Colors.grey)),
                    Text('12:12:12 am - 12-12-12 pm'),
                    SizedBox(height: 15),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/acoubth.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text(AppLocalizations.of(context)!.totalAccount),
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 20),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/SVG/images/discounts.svg',
                                    width: 14,
                                    height: 14,
                                  ),
                                  SizedBox(width: 5),
                                  Text(AppLocalizations.of(context)!.discounts),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    'assets/SVG/images/discounts.svg',
                                    width: 14,
                                    height: 14,
                                  ),
                                  SizedBox(width: 5),
                                  Text(AppLocalizations.of(context)!.dueAmount),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/jod.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text('12 jod'),
                              ],
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/jod.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text('10 jod'),
                              ],
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/images/jod.svg',
                                  width: 14,
                                  height: 14,
                                ),
                                SizedBox(width: 5),
                                Text('2 jod'),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Notes section
              Container(
                width: double.infinity,
                height: 100,
                color: Colors.grey.shade200,
                child: Text(
                  AppLocalizations.of(context)!.customerNotes,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              SizedBox(height: 20),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            'assets/SVG/images/speaker-transmit.svg',
                            width: 14,
                            height: 14,
                          ),
                          SizedBox(width: 5),
                          Text(AppLocalizations.of(context)!.orderStatus),
                        ],
                      ),
                      SizedBox(height: 20,),
                      Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              'assets/SVG/images/interface-time-clock-square-.svg',
                              width: 14,
                              height: 14,
                            ),
                            SizedBox(width: 5),
                            Text(AppLocalizations.of(context)!.waitingClients),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      CustomButtonHome(
                          onPressed: (){},
                          title: AppLocalizations.of(context)!.inProgress,
                          textColor: ColorManager.textColor),
                      SizedBox(height: 10,),
                      CustomButtonHome(
                          onPressed: (){},
                          title: "10 عملاء",
                          textColor: ColorManager.textColor),
                    ],
                  )
                ],
              ),

              // Status row
              SizedBox(height: 20),

              // Barcode section
              Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(AppLocalizations.of(context)!.scanThisCode, style: TextStyle(color: Colors.blue)),
                    SizedBox(height: 10),
                    Image.asset('assets/image/code.png', height: 80), // Replace with barcode image
                    SizedBox(height: 10),
                    Text(
                      AppLocalizations.of(context)!.pleaseDoNotHesitate,
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      AppLocalizations.of(context)!.thankYou,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 10),
                    Text(
                      AppLocalizations.of(context)!.companyPhone,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              // Buttons at the bottom
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  CustomButton(
                      onPressed: () {
                        print('طباعة');
                      },
                      title: AppLocalizations.of(context)!.print),
                  CustomButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      title: AppLocalizations.of(context)!.back),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
