import 'package:bookinzy/api/auth/email_check.dart';
import 'package:bookinzy/auth/password_screen.dart';
import 'package:bookinzy/auth/register_screen.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/language_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController emailTextController =
      TextEditingController(text: "Tooky-10@hotmail.com");
  TextEditingController passwordTextController = TextEditingController();

  bool passwordVisibility1 = false;

  bool checkboxValue = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double wid = MediaQuery.of(context).size.width;

    return Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 20,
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
                      color: getIconColor(context),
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
                      'bookinzyForBusiness'.tr(),
                      style: TextStyle(
                          fontFamily: "ReadexPro",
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
                      'loginHeading'.tr(),
                      style: TextStyle(
                          fontFamily: "ReadexPro",
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: getTextColor(context)),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 60,
                      child: Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: emailTextController,
                          obscureText: false,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'emailEmptyError'.tr();
                            }
                            // Regular expression for email validation
                            String emailRegex =
                                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$'; // Change this as needed
                            RegExp regExp = RegExp(emailRegex);
                            if (!regExp.hasMatch(value)) {
                              return 'emailInvalidError'.tr();
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'emailLabel'.tr(),
                            hintText: 'emailHint'.tr(),
                            labelStyle: TextStyle(
                                fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
                            hintStyle: TextStyle(
                                fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 12),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: darkGrey,
                                width: 0.6,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: primaryColor,
                                width: 1,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.red,
                                width: 0.3,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.red,
                                width: 0.3,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          style: TextStyle(
                            fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 24, 0, 0),
                      child: TextButton(
                        onPressed: () async {
                          if (_formKey.currentState != null && _formKey.currentState!.validate()) {
                            Map<String, dynamic>? resp = await checkEmail(
                                email: emailTextController.text
                                    .toLowerCase()
                                    .trim());

                            if (resp == null) {
                              Fluttertoast.showToast(msg: "serverError".tr());
                            } else {
                              // print(resp["data"]);
                              if (resp["success"] == false) {
                                Navigator.of(context).pushReplacement(
                                    CupertinoPageRoute(
                                        builder: (context) => RegisterScreen(
                                            email: emailTextController.text)));
                              } else if (resp["success"] == true) {
                                Navigator.of(context).pushReplacement(
                                    CupertinoPageRoute(
                                        builder: (context) => PasswordScreen(
                                            email: emailTextController.text
                                                .toLowerCase()
                                                .trim())));
                              } else {
                                Fluttertoast.showToast(msg: "serverError".tr());
                              }
                            }
                          }

                          //
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: primaryColor,
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Text('continue'.tr(),
                            style:
                                TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                              child: Divider(
                            color: Colors.grey,
                            thickness: 0.4,
                          )),
                          /*  Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Text("OR"),
                        ),*/
                          Expanded(
                              child: Divider(
                            color: Colors.grey,
                            thickness: 0.4,
                          ))
                        ],
                      ),
                    ),
                    /*  SizedBox(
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
                  ),*/
                    SizedBox(
                      height: 10,
                    ),
                    /*  SizedBox(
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
                  ),*/
                    SizedBox(
                      height: 10,
                    ),
                    /*  SizedBox(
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
                        LanguageButton(),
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
      );
  }
}
