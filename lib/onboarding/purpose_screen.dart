import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class MainPurposeScreen extends StatefulWidget {
  OnBoardingRequestModel data;
  MainPurposeScreen({super.key, required this.data});

  @override
  _MainPurposeScreenState createState() => _MainPurposeScreenState();
}

class _MainPurposeScreenState extends State<MainPurposeScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();


  int size=44;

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
                  flex: 2,
                  child: Divider(color: primaryColor,thickness: 2,)),
              Expanded(
                  flex: 7,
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

                        "mainPurposeText".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),


                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Radio<int>(
                          value: 44, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'bookingServices'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Radio<int>(
                          value: 45, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'ticketServices'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Radio<int>(
                          value: 46, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Expanded(
                          child: Text(
                            'rentingServices'.tr(),
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: getTextColor(context)),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Radio<int>(
                          value: 47, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'others'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        )
                      ],
                    ),



                    SizedBox(height: 25,),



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
              //  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ServicesOfferScreen(data:widget.data..addAll({"main_purpose":size.toString()}))));

                OnBoardingRequestModel obr = widget.data;
                obr.mainPurpose=size.toString();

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
