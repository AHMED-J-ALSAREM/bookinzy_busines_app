import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HearAboutScreen extends StatefulWidget {
  OnBoardingRequestModel data;
  HearAboutScreen({super.key, required this.data});

  @override
  _HearAboutScreenState createState() => _HearAboutScreenState();
}

class _HearAboutScreenState extends State<HearAboutScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();


  int size=17;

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
                  flex: 8,
                  child: Divider(color: primaryColor,thickness: 2,)),
              Expanded(
                  flex: 0,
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
                        "accountStep".tr(),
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
                        "hearAboutText".tr(),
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
                          value: 17, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'hearAboutChoice1'.tr(),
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
                          value: 18, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Expanded(
                          child: Text(
                            'hearAboutChoice2'.tr(),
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
                          value: 19, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'hearAboutChoice3'.tr(),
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
                          value: 20, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          'hearAboutChoice4'.tr(),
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
                          value: 21, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Expanded(
                          child: Text(
                            'hearAboutChoice5'.tr(),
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
                          value: 22,
                          groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },



                        ),
                        Text(
                          'other'.tr(),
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



                OnBoardingRequestModel obr = widget.data;
                obr.referral=size.toString();
                obr.bookingForm='ar';
                obr.workflowsLanStaff='ar';
                obr.workflowsLanCustomers='ar';

                checkOnboarding(obr, context);



              },
              style: TextButton.styleFrom(

                elevation: 5,

              ),
              child: Text('done'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),

          SizedBox(height: 5,),
        ],
      ),
      );
  }
}
