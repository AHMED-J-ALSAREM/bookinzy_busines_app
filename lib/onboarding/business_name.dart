import 'package:bookinzy/api/domain_check_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class BusinessNameScreen extends StatefulWidget {

  OnBoardingRequestModel data;
   BusinessNameScreen({super.key, required this.data});

  @override
  _BusinessNameScreenState createState() => _BusinessNameScreenState();
}

class _BusinessNameScreenState extends State<BusinessNameScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController businessNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();
  TextEditingController domainController = TextEditingController();


  @override
  void initState() {

    getData();
    super.initState();
  }

  void getData(){



    if(widget.data.businessName!=null){
      businessNameController.text = widget.data.businessName!;
    }

    if(widget.data.website!=null){
      websiteController.text = widget.data.website!;
    }

    if(widget.data.domain!=null){
      domainController.text = widget.data.domain!;
    }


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
          Divider(),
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

                        'whatsYourBusinessName'.tr(),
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
                        'businessNameInfo'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "businessName".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(height: 5,),
                    SizedBox(
                      height: 50,
                      child: TextFormField(
                        controller: businessNameController,
                        obscureText: false,
                        decoration: InputDecoration(

                          hintText: 'businessNameHint'.tr(),

                          hintStyle: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey
                          ),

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
                    SizedBox(height: 25,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'website'.tr(),
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: getTextColor(context)
                              ),
                            ),
                            TextSpan(
                              text: ' (${"optional".tr()})',
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey
                              ),
                            ),

                          ],
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ), textScaler: TextScaler.linear(MediaQuery.of(context).textScaleFactor),
                      ),
                    ),
                    SizedBox(height: 5,),
                    SizedBox(
                      height: 50,

                      child: TextFormField(
                        controller: websiteController,
                        obscureText: false,
                        decoration: InputDecoration(

                          hintText: 'websiteHint'.tr(),

                          hintStyle: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey
                          ),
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
                    SizedBox(height: 25,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'domainName'.tr(),
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: getTextColor(context)
                              ),
                            ),
                            TextSpan(
                              text: ' (${"url".tr()})',
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey
                              ),
                            ),

                          ],
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ), textScaler: TextScaler.linear(MediaQuery.of(context).textScaleFactor),
                      ),
                    ),
                    SizedBox(height: 5,),
                    SizedBox(
                      height: 50,

                      child: TextFormField(
                        controller: domainController,
                        obscureText: false,
                        decoration: InputDecoration(

                          hintText: 'domainNameHint',

                          hintStyle: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey
                          ),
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

                if(businessNameController.text.isEmpty){
                  Fluttertoast.showToast(msg: 'businessNameRequired'.tr());
                  return;
                }
                if(domainController.text.isEmpty){
                  Fluttertoast.showToast(msg: "domainNameRequired".tr());
                  return;
                }
                if( !(RegExp(r'^[a-zA-Z0-9]+$').hasMatch(domainController.text))){
                  Fluttertoast.showToast(msg: "domainNameError".tr(),toastLength: Toast.LENGTH_LONG);
                  return;
                }

                if(widget.data.domain!=domainController.text){

                  bool? chek = await checkDomain(domain: domainController.text);
                  if(chek==null){

                    Fluttertoast.showToast(msg: "serverError".tr());
                    return;
                  }
                  if(chek==false){

                    Fluttertoast.showToast(msg: "domainNotAvailable".tr());
                    return;
                  }else{


                  }

                }

                OnBoardingRequestModel obr = widget.data;
                obr.businessName=businessNameController.text;
                obr.domain=domainController.text;
                obr.website=websiteController.text;

                checkOnboarding(obr, context);


              },

              child: Text('nextStep'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),

          SizedBox(height: 5,),
        ],
      ),
      );
  }
}
