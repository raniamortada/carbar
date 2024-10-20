import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:carbar/view/definition_of_expenses/definition_of_expenses_screen.dart';
import 'package:carbar/view/number_of_cars/number_of_cars_screen.dart';
import 'package:carbar/view/orderDetails/order_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../garage_settings/garage_settings_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/SVG/images/TEXTS.svg',
              width: 50,
              height: 30,
            ),
            SizedBox(width: 70,),
            SizedBox(width: 10,),
          ],
        ),
        actions:[
          Text("00,00  USD\nHello, Belal",
            style: TextStyle(fontSize: 10),
          ),
        SizedBox(width: 10,),
        CircleAvatar(
          radius: 20,
          backgroundImage:
          AssetImage('assets/image/Ellipse 1.png'),
        ),
          SizedBox(width: 15,)
        ]
      ),
      drawer: DrawerWidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(AppLocalizations.of(context)!.tripLocation,
                      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,
                        color: ColorManager.textColor
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/SVG/images/location pin.svg',
                      width: 20,
                      height: 20,
                    ),

                  ],
                ),
                Center(child: Text("Desa Cibedug - Kec. Ciawi - Kab. Bogor")),
                SizedBox(height: 20,),
                Image.asset(
                  "assets/image/Mapsicle Map.png",
                  height: MediaQuery.sizeOf(context).height *0.5,
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
                SizedBox(height: 20),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: GridView(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4),
                    children: [
                      BuildAdministrativeList(
                        image: "assets/SVG/images/search.svg",
                        text: AppLocalizations.of(context)!.search,
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => Scaffold()));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/user-add.svg",
                        text: AppLocalizations.of(context)!.newclient,
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) =>
                                  DefinitionOfExpensesScreen()));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/new_case.svg",
                        text: AppLocalizations.of(context)!.newCase,
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) =>
                                  NumberOfCarsScreen()));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/sessions.svg",
                        text: AppLocalizations.of(context)!.sessions,
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) =>
                                  OrderDetailsScreen()));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/compaines.svg",
                        text: AppLocalizations.of(context)!.company,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) =>
                          //         SearchScreen(direction: 'اضافة شركه')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/addcaza.svg",
                        text: AppLocalizations.of(context)!.addTheStoryteller,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) =>
                          //         SearchScreen(direction: 'اضافة القاصة')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/payments.svg",
                        text: AppLocalizations.of(context)!.payment,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) =>
                          //         SearchScreen(direction: 'اضافة دفعه')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text:
                        AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          // Navigator.of(context).push(MaterialPageRoute(
                          //     builder: (_) => SearchScreen(
                          //         direction: 'المصاريف الإدارية')));
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
