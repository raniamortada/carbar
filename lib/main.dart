import 'package:carbar/controller/languag_cubit/loce_cubit.dart';
import 'package:carbar/controller/languag_cubit/loce_state.dart';
import 'package:carbar/view/auth/login_screen.dart';
import 'package:carbar/view/expense/expense_add_screen.dart';
import 'package:carbar/view/garage_settings/garage_settings_screen.dart';
import 'package:carbar/view/home/home_screen.dart';
import 'package:carbar/view/number_of_cars/number_of_cars_screen.dart';
import 'package:carbar/view/salary/salary_screen.dart';
import 'package:carbar/view/splash/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'shared/local/cach_helper.dart';
import 'shared/remote/dio.dart';
import 'view/add_new_card/add_new_card_screen.dart';
import 'view/auth2/forgot_password2.dart';
import 'view/edit_profile/edit_profile_screen.dart';
import 'view/my_booking/my_booking_screen.dart';
import 'view/orderDetails/order_details_screen.dart';
import 'view/payment_details/payment_details_screen.dart';
import 'view/payment_done_show/payment_done_show_screen.dart';
import 'view/payment_options/payment_options_screen.dart';
import 'view/profile/profile_screen.dart';
import 'view/send_message/send_message_screen.dart';
import 'view/show_payment_details/show_payment_details_screen.dart';
import 'view/vehicle_expenses/vehicle_expenses_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  await DioHelper.initail();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LanguageCubit()..getSavedLanguage(),),
      ],
      child: BlocBuilder<LanguageCubit, languageStates>(
        builder: (context, state) {
          print(CacheHelper.getString('token'));
          if (state is changeLanguageState) {
            return MaterialApp(
              theme: ThemeData(
                  scaffoldBackgroundColor: Colors.white,
                  fontFamily: 'Switzer'
              ),
              builder: (context, widget) =>
                  ResponsiveWrapper.builder(
                    BouncingScrollWrapper.builder(context, widget!),
                    maxWidth: 1250,
                    minWidth: 375,
                    defaultScale: true,
                    breakpoints: const [
                      ResponsiveBreakpoint.autoScale(375, name: 'SM'),
                      ResponsiveBreakpoint.autoScale(800, name: 'MD'),
                      ResponsiveBreakpoint.autoScale(1000, name: 'LG'),
                      ResponsiveBreakpoint.autoScale(1250, name: 'XL'),
                      ResponsiveBreakpoint.autoScale(2460, name: '2XL'),
                    ],
                  ),
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              locale: state.locale,
              debugShowCheckedModeBanner: false,
              home: ForgotPassword2()
              //(CacheHelper.getString('token')!= '') ? const HomeScreen() : const LoginScreen(),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
