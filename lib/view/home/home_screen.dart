import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:carbar/view/client/client_screen.dart';
import 'package:carbar/view/company/company_screen.dart';
import 'package:carbar/view/customer_account/customer_account_screen.dart';
import 'package:carbar/view/definition_of_expenses/definition_of_expenses_screen.dart';
import 'package:carbar/view/employee/employee_screen.dart';
import 'package:carbar/view/expense/expense_add_screen.dart';
import 'package:carbar/view/expense/expense_type_screen.dart';
import 'package:carbar/view/home/view_map.dart';
import 'package:carbar/view/issuance/issuance_screen.dart';
import 'package:carbar/view/number_of_cars/number_of_cars_screen.dart';
import 'package:carbar/view/orderDetails/order_details_screen.dart';
import 'package:carbar/view/partners_and_contributors/partners_and_contributors.dart';
import 'package:carbar/view/salary/salary_screen.dart';
import 'package:carbar/view/vehicle_expenses/vehicle_expenses_screen.dart';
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
                //MapScreen(),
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
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => Scaffold())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/user-add.svg",
                        text: AppLocalizations.of(context)!.garageReservation,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => DefinitionOfExpensesScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/new_case.svg",
                        text: AppLocalizations.of(context)!.chargingStationReservation,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => NumberOfCarsScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/sessions.svg",
                        text: AppLocalizations.of(context)!.maintenanceCenterReservation,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => OrderDetailsScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/compaines.svg",
                        text: AppLocalizations.of(context)!.issueInvoice,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => IssuanceScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/addcaza.svg",
                        text: AppLocalizations.of(context)!.newClient,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => NewClientScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/payments.svg",
                        text: AppLocalizations.of(context)!.garageSettings,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => GarageSettingsScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.numberOfCars,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => NumberOfCarsScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.addEmployee,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => EmployeeScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.createSalary,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => SalaryScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.createNewCompany,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => CompanyScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.partnersAndContributors,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => PartnersAndContributors())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.defineExpenses,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => CreateNewTypeExpense())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.vehicleExpenses,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const VehicleExpensesScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.administrativeExpenses,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => AddExpenseScreen())
                          );
                        },
                      ),
                      BuildAdministrativeList(
                        image: "assets/SVG/images/salary.svg",
                        text: AppLocalizations.of(context)!.customerAccounting,
                        onTap: () {
                          Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => AddCustomerAccountScreen())
                          );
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
