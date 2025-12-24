import 'package:bookinzy/api/auth/otp_send_api.dart';
import 'package:bookinzy/api/auth/register_api.dart';
import 'package:bookinzy/auth/login_screen.dart';
import 'package:bookinzy/auth/otp_screen.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/widgets/country_code_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  final String email;

  const RegisterScreen({super.key, required this.email});

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

//  TextEditingController emailTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
  TextEditingController confirmPasswordTextController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool passwordVisibility1 = false;

  bool passwordVisibility2 = false;

  String _selectedCountry = "Saudi Arabia";

  bool checkboxValue = false;

  String selectedCode = "+966";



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
                      color: black,
                      size: 26,
                    ),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-1.00, 0.00),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 20, 0, 10),
                  child: Text(
                    'Create a business account',
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: getTextColor(context)),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(-1.00, 0.00),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 30),
                  child: Text(
                    'You\'re almost there! Create your new account for ... by completing these details.',
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: getTextColor(context)),
                  ),
                ),
              ),
              Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 60,
                      child: TextFormField(
                        controller: firstNameController,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'pleaseEnterFirstName'.tr();
                          }
                          // Regular expression for full name validation
                          String fullNameRegex =
                              r'^[a-zA-Z]+(?: [a-zA-Z]+)*$'; // Allows alphabetic characters and spaces
                          RegExp regExp = RegExp(fullNameRegex);
                          if (!regExp.hasMatch(value)) {
                            return 'nameErrorMessage'.tr();
                          }
                          return null;
                        },
                        obscureText: false,
                        decoration: InputDecoration(
                          labelText: 'firstName'.tr(),
                          hintText: 'enterFirstNameHere'.tr(),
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
                      height: 60,
                      child: TextFormField(
                        controller: lastNameController,
                        obscureText: false,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'pleaseEnterLastName'.tr();
                          }
                          // Regular expression for full name validation
                          String fullNameRegex =
                              r'^[a-zA-Z]+(?: [a-zA-Z]+)*$'; // Allows alphabetic characters and spaces
                          RegExp regExp = RegExp(fullNameRegex);
                          if (!regExp.hasMatch(value)) {
                            return 'nameErrorMessage'.tr();
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'lastName'.tr(),
                          hintText: 'enterLastNameHere'.tr(),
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
                      height: 60,
                      child: TextFormField(
                        controller: TextEditingController(text: widget.email),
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
                      height: 60,
                      child: TextFormField(
                        controller: passwordTextController,
                        obscureText: !passwordVisibility1,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'passwordRequired'.tr();
                          }
                          if (value.length < 8) {
                            return 'passwordCharactersError'.tr();
                          }
                          return null;
                        },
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
                    SizedBox(
                      height: 60,
                      child: TextFormField(
                        controller: confirmPasswordTextController,
                        obscureText: !passwordVisibility2,
                        validator: (String? value) {
                          if (value!.isEmpty) {
                            return 'pleaseConfirmPassword'.tr();
                          }
                          if (value != passwordTextController.text) {
                            return 'passwordNotMatch'.tr();
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          labelText: 'confirmPassword'.tr(),
                          hintText: 'confirmPasswordHint'.tr(),
                          suffixIcon: GestureDetector(
                            onTap: () {
                              passwordVisibility2 = !passwordVisibility2;
                              setState(() {});
                            },
                            child: passwordVisibility2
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
                      height: 15,
                    ),
                    SizedBox(
                      height: 50,
                      width: 120,
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              final picked = await selectCountryCode(context);
                              // Null check
                              if (picked != null) {
                                setState(() {
                                  selectedCode = picked.dialCode;
                                });
                              }
                            },
                            child: Container(
                              height: 48,
                              width: 80,
                              padding: EdgeInsets.only(left: 10, bottom: 0),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.horizontal(
                                      left: Radius.circular(6)),
                                  border: Border.all(
                                    color: primaryColor,
                                    width: 0.6,
                                  ),
                                  color: Colors.white),
                              child: Row(
                                children: [
                                  Text(
                                    selectedCode,
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal,
                                        color: getTextColor(context)),
                                  ),Spacer(),
                                  Icon(Icons.arrow_drop_down)
                                ],
                              )

                              ,
                            ),
                          ),

                          Expanded(
                            child: TextFormField(
                              controller: phoneController,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'phone'.tr(),
                                hintText: 'phoneHint'.tr(),
                                labelStyle: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
                                hintStyle: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 12),
                                disabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: darkGrey,
                                    width: 0.6,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: darkGrey,
                                    width: 0.6,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: primaryColor,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 0.3,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 0.3,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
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
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    GestureDetector(
                      onTap: () async {
                        final picked = await selectCountryCode(context);
                        // Null check
                        if (picked != null) {
                          setState(() {
                            _selectedCountry = picked.name;
                          });
                        }
                      },
                      child: Container(
                        height: 50,
                        padding: EdgeInsets.only(left: 10, bottom: 0),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(6)),
                            border: Border.all(
                              color: primaryColor,
                              width: 0.6,
                            ),
                            color: Colors.white),
                        child: Row(
                          children: [
                            Text(
                              _selectedCountry,
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                            ),Spacer(),
                            Icon(Icons.arrow_drop_down)
                          ],
                        )

                        /*DropdownButton<String>(
                          items: [
                            DropdownMenuItem(
                              child: Text("Saudi Arabia"),
                              value: "Saudi Arabia",
                            ),
                            DropdownMenuItem(
                              child: Text("Pakistan"),
                              value: "Pakistan",
                            ),
                            DropdownMenuItem(
                              child: Text("Canada"),
                              value: "Canada",
                            ),
                          ],
                          isExpanded: true,
                          value: _selectedCountry,
                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                          onChanged: (String? value) {
                            _selectedCountry = value!;
                          },
                        )*/,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 25, 0, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Theme(
                            data: ThemeData(
                              checkboxTheme: CheckboxThemeData(
                                visualDensity: VisualDensity.compact,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              unselectedWidgetColor: Colors.grey,
                            ),
                            child: Checkbox(
                              value: checkboxValue,
                              onChanged: (newValue) async {
                                setState(() => checkboxValue = newValue!);
                              },
                              activeColor: primaryColor,
                              checkColor: Colors.white,
                            ),
                          ),
                          Flexible(
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'agreementText1'.tr(),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                        color: getTextColor(context)),
                                  ),
                                  TextSpan(
                                    text: 'agreementText2'.tr(),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor),
                                  ),
                                  TextSpan(
                                    text: 'agreementText3'.tr(),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: primaryColor),
                                  ),
                                  TextSpan(
                                    text: 'agreementText4'.tr(),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        fontWeight: FontWeight.normal,
                                        color: getTextColor(context)),
                                  ),
                                  TextSpan(
                                      text: 'agreementText5'.tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: primaryColor))
                                ],
                                style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ), textScaler: TextScaler.linear(MediaQuery.of(context).textScaleFactor),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 25, 0, 0),
                      child: TextButton(
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            if (phoneController.text.isEmpty) {
                              Fluttertoast.showToast(
                                  msg: "phoneRequired".tr());
                              return;
                            }
                            if (checkboxValue != true) {
                              Fluttertoast.showToast(
                                  msg: "agreementErrorMessage".tr());
                              return;
                            }

                            RegisterResponse? resp = await registerApi(
                                email: widget.email,
                                password: passwordTextController.text,
                                fName: firstNameController.text,
                                lName: lastNameController.text,
                                country: _selectedCountry,
                                phone:
                                    selectedCode + phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''));


                            if (resp == null) {
                              Fluttertoast.showToast(msg: "serverError".tr());
                            } else {
                              if (resp.message !=
                                  "User created successfully") {
                                if (resp.message != null) {
                                  Fluttertoast.showToast(
                                      msg: resp.message.toString());
                                } else {
                                  Fluttertoast.showToast(msg: "error".tr());
                                }
                              } else {
                                Map<String, dynamic>? resp2 = await otpSendApi(
                                    phone: selectedCode +
                                        phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''));

                                if (resp2 == null) {
                                  Fluttertoast.showToast(msg: "phoneError".tr());
                                } else {
                                  if (resp2["message"] ==
                                      "OTP sent successfully") {
                                    Fluttertoast.showToast(
                                      msg: 'otpSuccessMessage'.tr(),
                                    );

                                    Provider.of<UserProvider>(context,listen: false).setUser(resp.user!);
                                    Provider.of<UserProvider>(context,listen: false).setToken(resp.token!);
                                    Navigator.of(context).pushReplacement(
                                        CupertinoPageRoute(
                                            builder: (context) => OtpScreen(
                                                phone: selectedCode +
                                                    phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''),
                                                otp: resp2['otp'].toString(),
                                                email: resp.user!.userEmail!,
                                            password: passwordTextController.text,
                                            )));
                                  } else {
                                    Fluttertoast.showToast(
                                            msg: resp2["message"] ?? "Phone Error");
                                  }
                                }
                              }
                            }
                          }

                          /* Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>BusinessNameScreen()));*/
                        },
                        style: TextButton.styleFrom(
                          elevation: 5,
                        ),
                        child: Text('createAccountButtonText'.tr(),
                            style: TextStyle(fontSize: 18,color: Colors.white)),
                      ),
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
