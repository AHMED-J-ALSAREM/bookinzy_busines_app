import 'package:bookinzy/api/auth/verify_email_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/main_menu.dart';
import 'package:bookinzy/models/user_model.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/setupguide/add_business_website.dart';
import 'package:bookinzy/setupguide/edit_location.dart';
import 'package:bookinzy/setupguide/setup_services.dart';
import 'package:bookinzy/setupguide/staffs/staff_manage.dart';
import 'package:bookinzy/setupguide/verify_email.dart';
import 'package:bookinzy/setupguide/working_hours.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SetupGuide extends StatefulWidget {
  const SetupGuide({super.key});

  @override
  _SetupGuideState createState() => _SetupGuideState();
}

class _SetupGuideState extends State<SetupGuide> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int size = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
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
      body: Consumer<UserProvider>(builder: (context, pp, child) {
        BUser user = pp.user!;

        return Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 40,
            ),
            Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: GestureDetector(
                    onTap: () {
                      //   Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                          /*child: Icon(
                            Icons.close,
                            color: black,
                            size: 28,
                          ),*/
                          ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.00, 0.00),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Text(
                              'setupGuide'.tr(),
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontFamily: "ReadexPro",
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: getTextColor(context)),
                            ),
                          ),
                        ),
                      ),
                      LogoutButton(),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                    flex: 0,
                    child: Divider(
                      color: primaryColor,
                      thickness: 2,
                    )),
                Expanded(
                    flex: 1, child: Divider(color: getDividerColor(context))),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Hero(
                        tag: "setup",
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6)),
                              color: primaryColor,
                              boxShadow: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? []
                                  : [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: Offset(0, 2),
                                      ),
                                    ]),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'welcomeMessage'.tr(args: ['Turki']),
                                  style: TextStyle(
                                      fontFamily: "ReadexPro",
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: offWhite),
                                ),
                              ),
                              SizedBox(
                                width: 12,
                              ),
                              Container(
                                  height: 120,
                                  width: 120,
                                  padding: EdgeInsets.all(10),
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      CircularProgressIndicator(
                                          value: 0.64,
                                          color: offWhite,
                                          backgroundColor: Theme.of(context)
                                                      .brightness ==
                                                  Brightness.dark
                                              ? Colors.white.withOpacity(0.2)
                                              : textDarkBlue.withOpacity(0.5),
                                          strokeWidth: 5),
                                      SizedBox.expand(
                                        child: Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            children: [
                                              Text(
                                                '64%',
                                                style: TextStyle(
                                                    fontFamily: "ReadexPro",
                                                    fontSize: 22,
                                                    fontWeight: FontWeight.bold,
                                                    color: offWhite),
                                              ),
                                              Text(
                                                'completed'.tr(),
                                                style: TextStyle(
                                                    fontFamily: "ReadexPro",
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color: offWhite),
                                              ),
                                            ],
                                          ),
                                        ),
                                      )
                                    ],
                                  ))
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(6)),
                            color: getCardColor(context),
                            border: Border.all(
                                color: getDividerColor(context), width: 0.8)),
                        child: ExpandablePanel(
                          controller:
                              ExpandableController(initialExpanded: true),
                          theme: ExpandableThemeData(
                              iconColor: getIconColor(context),
                              iconSize: 30,
                              iconPadding: const EdgeInsets.all(12.0),
                              collapseIcon: Icons.keyboard_arrow_down,
                              expandIcon: Icons.keyboard_arrow_up),
                          header: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'accountVerification'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: getTextColor(context)),
                                    ),
                                    Text(
                                      'tasksCompleted'.tr(args: ['2', '3']),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color:
                                              getSecondaryTextColor(context)),
                                    ),
                                  ],
                                ),
                              ),
                              /* SizedBox(
                              width: 12,
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).pop();
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Container(
                                  child: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: black,
                                    size: 28,
                                  ),
                                ),
                              ),
                            )*/
                            ],
                          ),
                          collapsed: SizedBox.shrink(),
                          expanded: Column(
                            children: [
                              SizedBox(
                                height: 15,
                              ),
                              Divider(
                                  thickness: 0.5,
                                  color: getDividerColor(context)),
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/acceptfalse.png",
                                    width: 25,
                                    height: 25,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    'createAccount'.tr(),
                                    style: TextStyle(
                                        fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        decoration: TextDecoration.lineThrough,
                                        decorationThickness: 0.5,
                                        fontWeight: FontWeight.w600,
                                        color: getSecondaryTextColor(context)),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/acceptfalse.png",
                                    width: 25,
                                    height: 25,
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    'verifyMobile'.tr(),
                                    style: TextStyle(
                                        fontFamily: "ReadexPro",
                                        fontSize: 14,
                                        decoration: TextDecoration.lineThrough,
                                        decorationThickness: 0.5,
                                        fontWeight: FontWeight.w600,
                                        color: getSecondaryTextColor(context)),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () {
                                  verifyEmail(
                                      email: user.userEmail ?? "",
                                      token: pp.token!);
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) => VerifyEmailScreen(
                                          email: user.userEmail ?? "")));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      user.verifyEmail == true
                                          ? "assets/images/acceptfalse.png"
                                          : "assets/images/accept.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'verifyEmail'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(6)),
                            color: getCardColor(context),
                            border: Border.all(
                                color: getDividerColor(context), width: 0.8)),
                        child: ExpandablePanel(
                          controller:
                              ExpandableController(initialExpanded: true),
                          theme: ExpandableThemeData(
                              iconColor: getIconColor(context),
                              iconSize: 30,
                              iconPadding: const EdgeInsets.all(12.0),
                              collapseIcon: Icons.keyboard_arrow_down,
                              expandIcon: Icons.keyboard_arrow_up),
                          header: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'setupMessage'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: getTextColor(context)),
                                    ),
                                    Text(
                                      'tasksCompleted'.tr(args: ['1', '5']),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color:
                                              getSecondaryTextColor(context)),
                                    ),
                                  ],
                                ),
                              ),
                              /*  SizedBox(
                                width: 12,
                              ),
                              GestureDetector(
                                onTap: () {
                                  //Navigator.of(context).pop();
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Container(
                                    child: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: black,
                                      size: 28,
                                    ),
                                  ),
                                ),
                              )*/
                            ],
                          ),
                          collapsed: SizedBox.shrink(),
                          expanded: Column(
                            children: [
                              SizedBox(
                                height: 15,
                              ),
                              Divider(
                                  thickness: 0.5,
                                  color: getDividerColor(context)),
                              SizedBox(
                                height: 20,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) =>
                                          EditLocationScreen()));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      user.address == null
                                          ? "assets/images/accept.png"
                                          : "assets/images/acceptfalse.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'addBusinessAddress'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () async {
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) =>
                                          AddBusinessWebsite()));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      user.website != null
                                          ? "assets/images/acceptfalse.png"
                                          : "assets/images/accept.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'addBusinessWebsite'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) => SetupServices()));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/accept.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'setupServiceList'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) =>
                                          StaffManageScreen()));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/accept.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'setupTeamMembers'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(CupertinoPageRoute(
                                      builder: (context) =>
                                          WorkingHoursScreen()));
                                },
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/accept.png",
                                      width: 25,
                                      height: 25,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      'setupWorkingHours'.tr(),
                                      style: TextStyle(
                                          fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: primaryColor),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      SizedBox(
                        height: 25,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Divider(color: getDividerColor(context)),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(context).push(
                      CupertinoPageRoute(builder: (context) => MainMenu()));
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child: Text('done'.tr(),
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
            SizedBox(
              height: 5,
            ),
          ],
        );
      }),
    );
  }
}
