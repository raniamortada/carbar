
import 'package:carbar/utills/colors.dart';
import 'package:carbar/utills/components.dart';
import 'package:carbar/view/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class Congratulation extends StatelessWidget {
  const Congratulation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(AppLocalizations.of(context)!.congratulationNowYouAreRegistered,
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 34),
                SvgPicture.asset(
                  'assets/SVG/images/congratulaion.svg',
                  fit: BoxFit.cover,
                ),

                const SizedBox(height: 34),
                Text(
                  AppLocalizations.of(context)!.youHaveDaysToTryThe,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ColorManager.primaryColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.program,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: ColorManager.primaryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 34),
                    Text(
                      AppLocalizations.of(context)!.subscribeNow,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: ColorManager.textColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
                const SizedBox(height: 70),
                CustomButton(
                  onPressed: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (_)=> LoginScreen()));
                  },
                  title: AppLocalizations.of(context)!.start,
                )

              ],
            ),
          ),
        ),
      ),
    );

  }
}