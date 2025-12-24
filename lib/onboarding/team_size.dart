import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TeamSizeScreen extends StatefulWidget {
  OnBoardingRequestModel data;
  TeamSizeScreen({super.key, required this.data});

  @override
  _TeamSizeScreenState createState() => _TeamSizeScreenState();
}

class _TeamSizeScreenState extends State<TeamSizeScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController businessNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  int size=48;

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
                  flex: 4,
                  child: Divider(color: primaryColor,thickness: 2,)),
              Expanded(
                  flex: 5,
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

                        'teamSizeText'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(height: 10,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'teamSizeDetail'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Row(
                      children: [
                        Radio<int>(
                          value: 48, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          "itsJustMe".tr(),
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
                          value: 49, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          '2-5People'.tr(),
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
                          value: 50, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          '6-10People'.tr(),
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
                          value: 51, groupValue: size, onChanged: (val){
                          setState(() {
                            size=val!;
                          });
                        },


                        ),
                        Text(
                          '11+People'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        )
                      ],
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                         color: primaryColor.withOpacity(0.2)
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset("assets/images/onboarding/idea.png",width: 25,height: 25,),
                            SizedBox(width: 10,),
                            Expanded(
                              child: Text(

                                "teamInfo".tr(),
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: getTextColor(context)),
                              ),
                            )
                          ],
                        ),
                      ),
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
                obr.teamSize=size.toString();

                checkOnboarding(obr, context);

              //  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>SetLocationScreen(data:widget.data..addAll({"team_size":size.toString()}))));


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
