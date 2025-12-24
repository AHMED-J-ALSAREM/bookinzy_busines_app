import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageSelectionScreen extends StatefulWidget {
  OnBoardingRequestModel data;
  LanguageSelectionScreen({super.key, required this.data});

  @override
  _LanguageSelectionScreenState createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController locationController = TextEditingController();

  bool checkboxValue = false;


  String selectedCountry = "SAR , Saudi Riyal";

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
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
          ),
          Align(
            alignment: AlignmentDirectional(1.00, 0.00),
            child: LogoutButton(),
          ),
          Row(
            children: [
              Expanded(
                  flex: 7,
                  child: Divider(color: primaryColor,thickness: 2,)),
              Expanded(
                  flex: 2,
                  child: Divider()),
            ],
          ),
          SizedBox(height: 10,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'accountSetup'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(

                        "preferredLanguageText".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(height: 30,),
                    Text(
                      "dashboard".tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                    SizedBox(height: 5,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: primaryColor,
                            width: 0.6,
                          ),
                          color: Colors.white),
                      child: DropdownButton<String>(
                        items: [
                          DropdownMenuItem(
                            value: "Arabic",
                            child: Text("arabic".tr()),
                          )
                        ],
                        isExpanded: true,
                        value: "Arabic",
                        underline: SizedBox.shrink(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {},
                      ),
                    ),
                    SizedBox(height: 20,),
                    Text(
                      "bookingForm".tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                    SizedBox(height: 5,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: primaryColor,
                            width: 0.6,
                          ),
                          color: Colors.white),
                      child: DropdownButton<String>(
                        items: [
                          DropdownMenuItem(
                            value: "Arabic",
                            child: Text("arabic".tr()),
                          )
                        ],
                        isExpanded: true,
                        value: "Arabic",
                        underline: SizedBox.shrink(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {},
                      ),
                    ),
                    SizedBox(height: 20,),
                    Text(
                      'notificationsToYou'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                    SizedBox(height: 5,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: primaryColor,
                            width: 0.6,
                          ),
                          color: Colors.white),
                      child: DropdownButton<String>(
                        items: [
                          DropdownMenuItem(
                            value: "Arabic",
                            child: Text("arabic".tr()),
                          )
                        ],
                        isExpanded: true,
                        value: "Arabic",
                        underline: SizedBox.shrink(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {},
                      ),
                    ),
                    SizedBox(height: 20,),
                    Text(
                      'notificationsToCustomers'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                    SizedBox(height: 5,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(6)),
                          border: Border.all(
                            color: primaryColor,
                            width: 0.6,
                          ),
                          color: Colors.white),
                      child: DropdownButton<String>(
                        items: [
                          DropdownMenuItem(
                            value: "Arabic",
                            child: Text("arabic".tr()),
                          )
                        ],
                        isExpanded: true,
                        value: "Arabic",
                        underline: SizedBox.shrink(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {},
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'languageInfo'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                      ),
                    ),

                    SizedBox(height: 5,),



                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Divider(),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: TextButton(
              onPressed: () async {
                OnBoardingRequestModel obr = widget.data;
                obr.locale='ar';
                obr.bookingForm='ar';
                obr.workflowsLanStaff='ar';
                obr.workflowsLanCustomers='ar';

                checkOnboarding(obr, context);
              },
              style: TextButton.styleFrom(

                elevation: 5,

              ),
              child: Text('nextStep'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),

          SizedBox(height: 5,),
        ],
      ),
      );
  }
}
