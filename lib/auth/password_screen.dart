import 'package:bookinzy/api/auth/login_api.dart';
import 'package:bookinzy/api/auth/login_response.dart';
import 'package:bookinzy/auth/login_screen.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/widgets/language_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordScreen extends StatefulWidget {
  final String email;

  const PasswordScreen({super.key, required this.email});

  @override
  _PasswordScreenState createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController emailTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController(text: "Na101918!");

  bool passwordVisibility1 = false;

  bool checkboxValue = false;

  @override
  void initState() {
    setEmail();

    super.initState();
  }

  void setEmail() {
    emailTextController.text = widget.email;
    setState(() {});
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
              Align(
                alignment: AlignmentDirectional(-1.00, 0.00),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pushReplacement(CupertinoPageRoute(
                        builder: (context) => LoginScreen()));
                  },
                  child: Container(
                    child: Icon(
                      Icons.arrow_back_rounded,
                      color: getIconColor(context),
                      size: 26,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.00, 0.00),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 10, 0, 10),
                  child: Text(
                    "enterYourPassword".tr(),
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
                    "enterPasswordHeading".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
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
                    height: 50,
                    child: TextFormField(
                      controller: emailTextController,
                      obscureText: false,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'emailLabel'.tr(),
                        hintText: 'emailHint'.tr(),
                        enabled: true,
                        suffix: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pushReplacement(
                                CupertinoPageRoute(
                                    builder: (context) => LoginScreen()));
                          },
                          child: Container(
                            child: Text(
                              'edit'.tr(),
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: primaryColor),
                            ),
                          ),
                        ),
                        labelStyle: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        hintStyle: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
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
                      style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    height: 50,
                    child: TextFormField(
                      controller: passwordTextController,
                      obscureText: !passwordVisibility1,
                      decoration: InputDecoration(
                        labelText: 'password'.tr(),
                        hintText: 'passwordHint'.tr(),
                        suffixIcon: GestureDetector(
                          onTap: () {
                            passwordVisibility1 = !passwordVisibility1;
                            setState(() {});
                          },
                          child: passwordVisibility1
                              ? Icon(Icons.visibility_off)
                              : Icon(Icons.visibility),
                        ),
                        labelStyle: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        hintStyle: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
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
                      style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text(
                    'forgotYourPassword'.tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: primaryColor),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  TextButton(
                    onPressed: () async {
                      if (passwordTextController.text.isEmpty) {
                        Fluttertoast.showToast(msg: "enterYourPassword".tr());

                        return;
                      }

                      Map<String, dynamic>? resp = await loginApi(
                          email: emailTextController.text,
                          password: passwordTextController.text);

                      if (resp == null) {
                        Fluttertoast.showToast(msg: "serverError".tr());
                      } else {

                        print(resp['user']);

                        if (resp["message"] == "Record does not exist") {
                          Fluttertoast.showToast(msg: "Wrong Password");
                        } else {

                          if (resp["token"] == null) {
                            Fluttertoast.showToast(msg: "serverError".tr());
                            return;
                          }

                          LoginResponse loginResponse =
                              LoginResponse.fromJson(resp);
                          print(loginResponse.toJson());
                          
                          if (loginResponse.token == null || loginResponse.user == null) {
                            Fluttertoast.showToast(msg: "serverError".tr());
                            return;
                          }
                          
                          final SharedPreferences prefs = await SharedPreferences.getInstance();

                          prefs.setString('email', emailTextController.text);
                          prefs.setString('password', passwordTextController.text);
                          prefs.setString('token', loginResponse.token!);
                          Provider.of<UserProvider>(context,listen: false).setUser(loginResponse.user!);
                          Provider.of<UserProvider>(context,listen: false).setToken(loginResponse.token!);
                          if(loginResponse.user!.onboarded==true){
                            checkOnboarding(OnBoardingRequestModel.fromJson(resp["user"]), context);
                            /*Navigator.of(context).pushReplacement(
                                CupertinoPageRoute(
                                    builder: (context) => SetupGuide()));*/
                          }else{
                            checkOnboarding(OnBoardingRequestModel.fromJson(resp["user"]), context);
                          }


                        }
                      }
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: primaryColor,
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text('continue'.tr(),
                        style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                 /*
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                            child: Divider(
                          color: Colors.grey,
                          thickness: 0.4,
                        )),
                        Padding(
                          padding: EdgeInsets.all(4.0),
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
                            "assets/images/onboarding/faceid.webp",
                            width: 30,
                            height: 30,
                          ),
                          Image.asset(
                            "assets/images/onboarding/security.png",
                            width: 20,
                            height: 20,
                          ),
                          Expanded(
                              child: Text('Continue with Face ID',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: getTextColor(context), fontSize: 16))),
                        ],
                      ),
                    ),
                  ),
                  */

                  SizedBox(
                    height: 15,
                  ),
                  /*  GestureDetector(
                    onTap: (){
                      Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>RegisterScreen()));
                    },
                    child: RichText(
                      textScaleFactor:
                      MediaQuery.of(context).textScaleFactor,textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: 'Don\'t have a business account?',
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: getTextColor(context)),
                          ),
                          TextSpan(
                            text: ' Sign up',
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: primaryColor),
                          ),

                        ],
                        style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
*/
                  SizedBox(
                    height: 20,
                  ),
                  Text('doYouNeedHelp'.tr(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: getTextColor(context),
                          fontSize: 16)),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text:
                              'helpDescription'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 13,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        ),
                        TextSpan(
                          text: 'contactUs'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: primaryColor),
                        ),
                      ],
                      style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ), textScaler: TextScaler.linear(MediaQuery.of(context).textScaleFactor),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Image.asset(
                    "assets/images/logo2.webp",
                    height: wid / 7,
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
