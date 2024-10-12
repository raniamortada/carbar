import 'package:carbar/shared/local/cach_helper.dart';
import 'package:carbar/utills/components.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import 'update_password_screen.dart';

class EnterScreen extends StatefulWidget {
  var email;
  EnterScreen({@required this.email});

  @override
  _EnterScreenState createState() => _EnterScreenState();
}

class _EnterScreenState extends State<EnterScreen> {
  int _timer = 60;
  Timer? _countdownTimer;
  StreamController<ErrorAnimationType> errorController = StreamController<ErrorAnimationType>();
  var code;
  TextEditingController codeController = TextEditingController();
  final interval = const Duration(seconds: 1);
  final int timerMaxSeconds = 30;
  int currentSeconds = 0;
  Timer? timer;
  var time;

  String get timerText => '${((timerMaxSeconds - currentSeconds) ~/ 30).toString().padLeft(2, '0')}: ${((timerMaxSeconds - currentSeconds) % 60).toString().padLeft(2, '0')}';

  startTimeout({int? milliseconds}) {
    var duration = interval;
    timer = Timer.periodic(duration, (timer) {
      setState(() {});
      time = timer.tick;
      currentSeconds = timer.tick;
      if (timer.tick >= timerMaxSeconds) timer.cancel();
    });
  }

  @override
  void initState() {
    startTimeout();
    super.initState();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppLocalizations.of(context)!.enterCode,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[900],
              ),
            ),
            SizedBox(height: 10),
            Text(
              AppLocalizations.of(context)!.enterTheDigitVerificationSentTo,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            SvgPicture.asset(
              'assets/SVG/images/entar.svg',
              fit: BoxFit.cover,
            ),
            SizedBox(height: 30),
            Directionality(
              textDirection: TextDirection.ltr,
              child: PinCodeTextField(
                appContext: context,
                length: 6,
                obscureText: false,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                animationType: AnimationType.scale,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 50,
                  fieldWidth: 50,
                  borderWidth: 1,
                  activeColor: Colors.grey,
                  inactiveColor: Colors.grey,
                  inactiveFillColor: Colors.white,
                  selectedColor: Colors.black,
                  selectedFillColor: Colors.white,
                  activeFillColor: Colors.white,
                ),
                animationDuration: Duration(milliseconds: 300),
                backgroundColor: Colors.transparent,
                enableActiveFill: true,
                cursorColor: Colors.black,
                onCompleted: (v) {
                  print("Completed");
                },
                onChanged: (value) {
                  setState(() {
                    code = value;
                  });
                },
                beforeTextPaste: (text) {
                  return true;
                },
              ),
            ),
            SizedBox(height: 20),
            GestureDetector(
              onTap: () {
                if (time == 30) {
                  startTimeout();
                }
              },
              child: Text(
                '${AppLocalizations.of(context)!.resendCodeIn} $timerText ${AppLocalizations.of(context)!.second}${_timer > 1 ? '' : ''}',
                style: TextStyle(
                  color: time == 30 ? Colors.blue : Colors.red,
                ),
              ),
            ),
            SizedBox(height: 30),
            CustomButton(
              onPressed: () {
                print('CODE -> $code');
                if (code == '123456') {
                  CacheHelper.setString(key: 'reset-token', value: 'some-token').then((v) {
                    navigateTo(context: context, screen: UpdatePasswordScreen(widget.email));
                  });
                }
              },
              title: AppLocalizations.of(context)!.contINUE,
            )
          ],
        ),
      ),
    );
  }
}
