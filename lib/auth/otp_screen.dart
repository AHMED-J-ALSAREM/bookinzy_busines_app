import 'dart:async';

import 'package:bookinzy/api/auth/login_api.dart';
import 'package:bookinzy/api/auth/login_response.dart';
import 'package:bookinzy/api/auth/otp_send_api.dart';
import 'package:bookinzy/api/auth/otp_validate_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/setupguide/setup_guide.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OtpScreen extends StatefulWidget {

  final String otp;
  final String phone;
  final String email;
  final String password;
  const OtpScreen({super.key,required this.phone,required this.otp, required this.email, required this.password});

  @override
  _OtpScreenState createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController pinController =
  TextEditingController();


  @override
  void initState() {
    otp = widget.otp;
    startTimer();
    super.initState();
  }

  String otp = "";

  bool resend = false;

  bool resent = false;
  String? verificationId;
  Timer? timer;
  int start = 30;

  void startTimer() {
    pinController.text=otp;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (start == 0) {
        resend = true;
        timer.cancel();
      }

      start--;
      setState(() {});
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    if(timer!=null){

      timer!.cancel();
    }

    super.dispose();
  }

  Future<void> resendOtp() async {
    Map<String, dynamic>? resp =
        await otpSendApi(phone: widget.phone);

    if (resp == null) {
      Fluttertoast.showToast(msg: "serverError".tr());
    } else {
      if (resp["message"] == "otpSuccessMessage".tr()) {

        Fluttertoast.showToast(msg: 'codeSentAgain'.tr(),);
        resent = true;

        resend = false;
        start = 30;
        otp=resp["otp"].toString();
        print(otp);
        startTimer();

       // pinController.clear();
        setState(() {});
      } else {

        Fluttertoast.showToast(msg: "wrongOtp".tr());

      }

    }

  }

  @override
  Widget build(BuildContext context) {
    double wid = MediaQuery.of(context).size.width;

    return Theme(
      data: ThemeData.light().copyWith(
        primaryColor: primaryColor,
        scaffoldBackgroundColor: evenLightPurple,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor),
      ),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: evenLightPurple,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 50,
              ),
              /*Align(
                alignment: AlignmentDirectional(-1.00, 0.00),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: black,
                      size: 26,
                    ),
                  ),
                ),
              ),*/
              Align(
                alignment: AlignmentDirectional(0.00, 0.00),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 15, 0, 10),
                  child: Text(
                    'Bookinzy for Business',
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: getTextColor(context)),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.00, 0.00),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 20),
                  child: Text(
                    'otpSendMessage'.tr(args: [widget.phone]),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: getTextColor(context)),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.max,mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  SizedBox(
                    height: 50,
                    child:  PinCodeTextField(
                      controller: pinController,
                      length: 4,
                      obscureText: false,
                      animationType: AnimationType.fade,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        activeColor: primaryColor,
                        selectedFillColor: Colors.grey.shade400,
                        inactiveFillColor: Colors.grey.shade400,
                        selectedColor: Colors.grey.shade400,
                        inactiveColor: Colors.grey.shade400,
                        borderWidth: 1,
                        borderRadius: BorderRadius.circular(5),
                        fieldHeight: 50,
                        fieldWidth: 45,
                        activeFillColor: Colors.white,
                      ),
                      animationDuration: const Duration(milliseconds: 300),
                      backgroundColor: Colors.transparent,
                      enableActiveFill: true,
                      //      errorAnimationController: errorController,
                      //      controller: _codeController,
                      onCompleted: (v) {},
                      onChanged: (value) {
                        // this.smsCode = value;
                      },
                      beforeTextPaste: (text) {
                        return true;
                        //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                        //but you can show anything you want here, like your pop up saying wrong paste format or etc
                      },
                      appContext: context,
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(15.0),
                        child: Text(
                            "",
                            style: TextStyle(
                                color: getTextColor(context),
                                fontWeight: FontWeight.w400,
                                fontSize: 14)),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                       Text(
                        "didNotReceiveOtp".tr(),
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15),
                      ),
                      GestureDetector(
                        onTap: () async {
                          if (!resend) {
                            return;
                          }
                          resendOtp();

                        },
                        child: Text(
                          resend
                              ? "resend".tr()
                              :  "resendIn"
                            .tr(args: [start.toString()]),
                          style: TextStyle(
                            color: resend ? primaryColor : Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 24, 0, 0),
                    child: TextButton(
                      onPressed: () async {

                        Map<String, dynamic>? resp =
                        await otpValidateApi(phone: widget.phone,code:otp);

                        if (resp == null) {
                          Fluttertoast.showToast(msg: "serverError".tr());
                        } else {
                          if (resp["message"] == "otpValidatedMessage".tr()) {

                            Fluttertoast.showToast(msg: 'registerSuccess'.tr(),);
                            Map<String, dynamic>? resp = await loginApi(
                                email: widget.email,
                                password: widget.password);

                            if (resp == null) {
                              Fluttertoast.showToast(msg: "serverError".tr());
                            } else {


                                if (resp["token"] == null) {
                                  Fluttertoast.showToast(msg: "serverError".tr());
                                }

                                LoginResponse loginResponse =
                                LoginResponse.fromJson(resp);
                                print(loginResponse.toJson());
                                final SharedPreferences prefs = await SharedPreferences.getInstance();

                                prefs.setString('email', widget.email);
                                prefs.setString('password', widget.password);
                                prefs.setString('token', loginResponse.token!);
                                Provider.of<UserProvider>(context,listen: false).setUser(loginResponse.user!);
                                Provider.of<UserProvider>(context,listen: false).setToken(loginResponse.token!);
                                if(loginResponse.user!.onboarded==true){

                                  Navigator.of(context).pushReplacement(
                                      CupertinoPageRoute(
                                          builder: (context) => SetupGuide()));
                                }else{
                                  checkOnboarding(OnBoardingRequestModel.fromJson(resp["user"]), context);
                                }



                            }

                          } else {

                            Fluttertoast.showToast(msg: resp["message"]??"wrongOtp".tr());

                          }

                        }


    /*  Map<String, dynamic>? resp =
                      //  await checkEmail(email: emailTextController.text);

                        if (resp == null) {
                          Fluttertoast.showToast(msg: "serverError".tr());
                        } else {
                          if (resp["message"] == "Email does not exist") {

                            Navigator.of(context).pushReplacement(CupertinoPageRoute(
                                builder: (context) => RegisterScreen()));

                          } else {
                            CheckEmailResponse checkEmailResponse =
                            CheckEmailResponse.fromJson(resp);

                            Navigator.of(context).pushReplacement(CupertinoPageRoute(
                                builder: (context) => PasswordScreen(
                                    checkEmailResponse: checkEmailResponse)));
                          }

                        }*/

                        //
                      },
                      style: TextButton.styleFrom(
                        elevation: 5,
                      ),
                      child: Text('continue'.tr(),
                          style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                /*  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                            child: Divider(
                              color: Colors.grey,
                              thickness: 0.4,
                            )),
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text("OR"),
                        ),
                        Expanded(
                            child: Divider(
                              color: Colors.grey,
                              thickness: 0.4,
                            ))
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40,
                    child: TextButton(
                      onPressed: () async {},
                      style: TextButton.styleFrom(
                        backgroundColor: offWhite,
                        elevation: 0.5,
                        shadowColor: Colors.grey,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/onboarding/facebook.webp",
                            width: 20,
                            height: 20,
                          ),
                          Expanded(
                              child: Text('Continue with Facebook',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: getTextColor(context), fontSize: 16))),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 40,
                    child: TextButton(
                      onPressed: () async {},
                      style: TextButton.styleFrom(
                        backgroundColor: offWhite,
                        elevation: 0.5,
                        shadowColor: Colors.grey,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/onboarding/google.webp",
                            width: 20,
                            height: 20,
                          ),
                          Expanded(
                              child: Text('Continue with Google',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: getTextColor(context), fontSize: 16))),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 40,
                    child: TextButton(
                      onPressed: () async {},
                      style: TextButton.styleFrom(
                        backgroundColor: offWhite,
                        elevation: 0.5,
                        shadowColor: Colors.grey,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/images/onboarding/apple.webp",
                            width: 20,
                            height: 20,
                          ),
                          Expanded(
                              child: Text('Continue with Apple',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: getTextColor(context), fontSize: 16))),
                        ],
                      ),
                    ),
                  ),*/
                  SizedBox(
                    height: 30,
                  ),
                  Text('customerBooking'.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: getTextColor(context),
                          fontSize: 16)),
                  Text('customerBookingText'.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(color: getTextColor(context), fontSize: 14)),
                  Text('customerBookingButton'.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  SizedBox(
                    height: 15,
                  ),
                  Image.asset(
                    "assets/images/logo2.webp",
                    height: wid / 6,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/onboarding/flag.png",
                        height: 20,
                        width: 20,
                      ),
                      Text(
                        "arabic".tr(),
                        style: TextStyle(color: primaryColor),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Icon(
                        Icons.support,
                        color: primaryColor,
                      ),
                      Text(
                        "support".tr(),
                        style: TextStyle(color: primaryColor),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
