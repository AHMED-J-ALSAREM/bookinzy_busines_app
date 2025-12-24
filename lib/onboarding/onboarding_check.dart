import 'dart:convert';

import 'package:bookinzy/api/onboarding_api.dart';
import 'package:bookinzy/onboarding/account_type.dart';
import 'package:bookinzy/onboarding/all_done.dart';
import 'package:bookinzy/onboarding/business_name.dart';
import 'package:bookinzy/onboarding/currency_selection.dart';
import 'package:bookinzy/onboarding/hear_about.dart';
import 'package:bookinzy/onboarding/language_selection.dart';
import 'package:bookinzy/onboarding/purpose_screen.dart';
import 'package:bookinzy/onboarding/services_offered.dart';
import 'package:bookinzy/onboarding/set_location.dart';
import 'package:bookinzy/onboarding/team_size.dart';
import 'package:bookinzy/setupguide/setup_guide.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> checkOnboarding(OnBoardingRequestModel obr, BuildContext context) async {

  final SharedPreferences prefs = await SharedPreferences.getInstance();

  bool noAddress = prefs.getBool("noAddress")??false;

  Widget screen = const SetupGuide();

  if((obr.businessName==null)||(obr.businessName!.isEmpty)){
    obr.onboarded=false;
   screen= BusinessNameScreen(data: obr,);
  }else if((obr.domain==null)||(obr.domain!.isEmpty)){
    obr.onboarded=false;
   screen = BusinessNameScreen(data:obr);
  }else if((obr.accountType==null)||(obr.accountType!.isEmpty)){
    obr.onboarded=false;
    screen=AccountTypeScreen(data: obr);
  }else if((obr.mainPurpose==null)||(obr.mainPurpose!.isEmpty)){
    obr.onboarded=false;
    screen=MainPurposeScreen(data: obr);
  }else if((obr.services==null)||(obr.services!.isEmpty)){
    obr.onboarded=false;
    screen=ServicesOfferScreen(data: obr);
  }else if((obr.teamSize==null)||(obr.teamSize!.isEmpty)){
    obr.onboarded=false;
    screen=TeamSizeScreen(data: obr);
  }else if((obr.address==null)&&(!noAddress)){
    obr.onboarded=false;
    screen=SetLocationScreen(data: obr);
  }else if((obr.currency==null)||(obr.currency!.isEmpty)){
    obr.onboarded=false;
    screen=CurrencySelectionScreen(data: obr);
  }else if((obr.locale==null)||(obr.locale!.isEmpty)){
    obr.onboarded=false;
    screen=LanguageSelectionScreen(data: obr);
  }else if((obr.referral==null)||(obr.referral!.isEmpty)){
    obr.onboarded=false;
    screen=HearAboutScreen(data: obr);
  }else if(obr.onboarded!=true){
    String? val= await onBoardingApi(map:obr.toJson().map((key, value) => MapEntry(key, value.toString())));

    if(val==null){
      screen =AllDoneScreen();

    }else{
      Fluttertoast.showToast(msg: val);
    }

  }else{
    screen = const SetupGuide();
  }

  Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>screen));





}




OnBoardingRequestModel onBoardingRequestModelFromJson(String str) => OnBoardingRequestModel.fromJson(json.decode(str));

String onBoardingRequestModelToJson(OnBoardingRequestModel data) => json.encode(data.toJson());

class OnBoardingRequestModel {
  String? businessName;
  String? website;
  String? address;
  String? currency;
  String? latitude;
  String? longitude;
  bool? onboarded;
  bool? verifyEmail;
  String? mainPurpose;
  String? referral;
  String? accountType;
  String? teamSize;
  List<dynamic>? services;
  String? locale;
  String? bookingForm;
  String? workflowsLanStaff;
  String? workflowsLanCustomers;
  String? domain;

  OnBoardingRequestModel({
    required this.businessName,
    required this.website,
    required this.address,
    required this.currency,
    required this.latitude,
    required this.longitude,
    required this.onboarded,
    required this.verifyEmail,
    required this.mainPurpose,
    required this.referral,
    required this.accountType,
    required this.teamSize,
    required this.services,
    required this.locale,
    required this.bookingForm,
    required this.workflowsLanStaff,
    required this.workflowsLanCustomers,
    required this.domain,
  });

  factory OnBoardingRequestModel.fromJson(Map<String, dynamic> json) => OnBoardingRequestModel(
    businessName: json["business_name"],
    website: json["website"],
    address: json["address"],
    currency: json["currency"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    onboarded: json["onboarded"],
    verifyEmail: json["verifyEmail"],
    mainPurpose: json["main_purpose"],
    referral: json["referral"],
    accountType: json["account_type"],
    teamSize: json["team_size"],
    services: json["services"],
    locale: json["locale"],
    bookingForm: json["booking_form"],
    workflowsLanStaff: json["workflows_lan_staff"],
    workflowsLanCustomers: json["workflows_lan_customers"],
    domain: json["domain"],
  );

  Map<String, dynamic> toJson() => {
    "business_name": businessName,
    "website": website,
    "address": address,
    "currency": currency,
    "latitude": latitude,
    "longitude": longitude,
    "onboarded": onboarded,
    "verifyEmail": verifyEmail,
    "main_purpose": mainPurpose,
    "referral": referral,
    "account_type": accountType,
    "team_size": teamSize,
    "services[]": services,
    "locale": locale,
    "booking_form": bookingForm,
    "workflows_lan_staff": workflowsLanStaff,
    "workflows_lan_customers": workflowsLanCustomers,
    "domain": domain,
  };
}
