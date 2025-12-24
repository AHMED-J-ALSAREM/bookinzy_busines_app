import 'package:bookinzy/api/auth/logoutApi.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/theme_switcher.dart';
import 'package:bookinzy/dashboard/more/clients/business_settings.dart';
import 'package:bookinzy/dashboard/more/clients/share_booking_form.dart';
import 'package:bookinzy/dashboard/more/dashboard.dart';
import 'package:bookinzy/dashboard/more/payments/more_payments.dart';
import 'package:bookinzy/dashboard/more/reports/reports_screen.dart';
import 'package:bookinzy/models/user_model.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/language_selector.dart';
import 'package:bookinzy/widgets/font_selector.dart';
import 'package:bookinzy/privacy_policy_screen.dart';
import 'package:bookinzy/terms_conditions_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainMenuMore extends StatefulWidget {
  const MainMenuMore({super.key});

  @override
  State<MainMenuMore> createState() => _MainMenuMoreState();
}

class _MainMenuMoreState extends State<MainMenuMore> {


  @override
  Widget build(BuildContext context) {
  BUser? user = Provider.of<UserProvider>(context).user;
  print(user);
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [SizedBox(
                  height: 30,
                ),
                  CircularAvatar(radius:55),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    "${user?.firstName??"Anonymous"} ${user?.lastName??""}",
                    style: appFont(context,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: getTextColor(context)),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'viewAccount'.tr(),
                        style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: primaryColor),
                        textAlign: TextAlign.start,
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: primaryColor,
                        size: 15,
                      )
                    ],
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>MoreDashboard()));
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.home,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'dashboard'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>SharePageScreen()));
                     /* Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => BookingFormSettings()));*/
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.menu_book_outlined,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'bookingForm'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),

                  /*
                  GestureDetector(
                    onTap: (){

                      Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => OnlineProfileSettings()));
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.person_pin_rounded,
                              color: getTextColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'Online Profile',
                              style: appFont(context,
                                  textStyle: TextStyle(
                                      color: getTextColor(context),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 17)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.vertical_align_top_outlined,
                              color: getTextColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'Promote',
                              style: appFont(context,
                                  textStyle: TextStyle(
                                      color: getTextColor(context),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 17)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),


                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),

                  */
                  GestureDetector(
                    onTap: (){

                      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>MorePayments()));
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.payment,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'payments'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){

                      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ReportsScreen()));
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.bar_chart,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'reports'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){

                      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>BusinessSettings()));
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.business,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'businessSettings'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  /*
                  GestureDetector(
                    onTap: (){
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.send_to_mobile,
                              color: getTextColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'Refer & Earn',
                              style: appFont(context,
                                  textStyle: TextStyle(
                                      color: getTextColor(context),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 17)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.integration_instructions,
                              color: getTextColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'Integrations',
                              style: appFont(context,
                                  textStyle: TextStyle(
                                      color: getTextColor(context),
                                      fontWeight: FontWeight.w400,
                                      fontSize: 17)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  */

                  GestureDetector(
                    onTap: (){
                      showDialog(
                          context: context,
                          builder: (context) {
                            return LanguageSelector();
                          });
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.language,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              '${'language'.tr()} (${context.locale.toLanguageTag()})',
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.help,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'helpAndConnect'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  // سياسة الخصوصية
                  GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) => const PrivacyPolicyScreen(),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.privacy_tip_outlined,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'privacyPolicy'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  // الشروط والأحكام
                  GestureDetector(
                    onTap: (){
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) => const TermsConditionsScreen(),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.description_outlined,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'termsAndConditions'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  // الخطوط
                  GestureDetector(
                    onTap: (){
                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.transparent,
                        builder: (context) {
                          return Container(
                            decoration: BoxDecoration(
                              color: getCardColor(context),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(20),
                                topRight: Radius.circular(20),
                              ),
                            ),
                            padding: const EdgeInsets.all(20),
                            child: FontSelector(
                              onFontChanged: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.text_fields,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'fonts'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  ThemeSwitcher(),
                  Divider(
                    color: getDividerColor(context),thickness: 0.5,
                  ),
                  GestureDetector(
                    onTap: (){
                      logout(context);
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                          left: 20.0, right: 20.0, top: 2.0,bottom: 2),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Icon(
                              Icons.logout,
                              color: getIconColor(context),
                              size: 25,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15.0),
                            child: Text(
                              'logout'.tr(),
                              style: appFont(context,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.grey,
                            size: 20,
                          )
                        ],
                      ),
                    ),
                  ),
                SizedBox(height: 20,)
                ],
              ),
            ),
          ),

          Container(
              color: getCardColor(context),
              child: Divider(height: 2,)),
        ],
      ),
    );
  }
}

