import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WorkingHoursScreen extends StatefulWidget {
  const WorkingHoursScreen({super.key});

  @override
  _WorkingHoursScreenState createState() => _WorkingHoursScreenState();
}

class _WorkingHoursScreenState extends State<WorkingHoursScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  int _currentIndex = 0;

  bool _open = false;
  bool _open2 = false;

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
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            showNewSheet();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18,color: primaryColor)),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.add,
                size: 30,
              )
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
                onTap: (){
                  Navigator.of(context).pop();
                },
                child: SetupGuideWidget(context: context)),
            SizedBox(height: 8,),
            Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        child: Icon(
                          Icons.arrow_back,
                          color: getIconColor(context),
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.00, 0.00),
                  child: GestureDetector(
                    onTap: () {},
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        '',
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                  ),
                ),
                /*  Align(
                  alignment: AlignmentDirectional(1.00, 0.00),
                  child: GestureDetector(
                    onTap: () {
                     // showDownloadSheet();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        child: Image.asset(
                          "assets/images/ellipsis.png",
                          height: 22,
                          width: 22,
                          color: getIconColor(context),
                        ),
                      ),
                    ),
                  ),
                ),*/
              ],
            ),
            Divider(color: getDividerColor(context)),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'workingHours'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Row(
                        children: [
                          Text(
                            '1 - 7 April, 2023',
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: getTextColor(context)),
                          ),
                          Icon(Icons.keyboard_arrow_down_outlined)
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Expanded(
                        child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 1;
                                    });
                                  },
                                  child: Container(
                                    width: w / 2,
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 1
                                            ? textDarkBlue
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.all(
                                         Radius.circular(20),

                                        ),
                                        border: Border.all(
                                            color: _currentIndex == 1
                                                ? textDarkBlue
                                                : Colors.grey.shade400,
                                            width: 1,
                                            strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "team".tr(),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: _currentIndex == 1
                                              ? Colors.white
                                              : textDarkBlue,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 2;
                                    });
                                  },
                                  child: Container(
                                    width: w / 2,
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 2
                                            ? textDarkBlue
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.all(
                                           Radius.circular(20)),
                                        border: Border.all(
                                            color: _currentIndex == 2
                                                ? textDarkBlue
                                                : Colors.grey.shade400,
                                            width: 1,
                                            strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "week".tr(),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: _currentIndex == 2
                                              ? Colors.white
                                              : textDarkBlue,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _currentIndex == 1
                              ? Container(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _open = !_open;
                                          });
                                        },
                                        child: Container(
                                          child: Row(
                                            children: [

                                              CircularAvatar(radius:30),
                                              SizedBox(
                                                width: 15,
                                              ),
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Espinue Platform',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  Text(
                                                    '35h',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        color: Colors.grey),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                ],
                                              ),
                                              Spacer(),
                                              _open
                                                  ? Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_up_outlined))
                                                  : Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_down_outlined)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (_open)
                                        Column(
                                          children: [
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Row(
                                              children: [
                                                Text("Sat, 1 Apr"),
                                                Spacer(),
                                                Text(
                                                  "Not Working",
                                                  style: TextStyle(
                                                      color: Colors.grey),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Sun, 2 Apr"),
                                                Spacer(),
                                                Text(
                                                  "Not Working",
                                                  style: TextStyle(
                                                      color: Colors.grey),
                                                )
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Mon, 3 Apr"),
                                                Spacer(),
                                                Text("9:00am - 4:00pm")
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Tue, 4 Apr"),
                                                Spacer(),
                                                Text("9:00am - 4:00pm")
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Wed, 5 Apr"),
                                                Spacer(),
                                                Text("9:00am - 4:00pm")
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Thu, 6 Apr"),
                                                Spacer(),
                                                Text("9:00am - 4:00pm")
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Text("Fri, 7 Apr"),
                                                Spacer(),
                                                Text("9:00am - 4:00pm")
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Divider(color: getDividerColor(context)),
                                      SizedBox(
                                        height: 10,
                                      ),
                                    ],
                                  ),
                                )
                              : Container(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Sunday, 2 Apr",
                                                  style: TextStyle(fontFamily: "ReadexPro",
                                                      fontSize: 16,
                                                      fontWeight: FontWeight.w600,
                                                      color: getTextColor(context)),
                                                  textAlign: TextAlign.start,
                                                ),
                                                SizedBox(
                                                  height: 10,
                                                ),
                                                Text(
                                                  "No team members available",
                                                  style: TextStyle(
                                                      color: Colors.grey),
                                                ),
                                              ],
                                            ),
                                            Spacer(),
                                            Container(
                                                child: Icon(Icons
                                                    .keyboard_arrow_down_outlined)),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Divider(color: getDividerColor(context)),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _open2 = !_open2;
                                          });
                                        },
                                        child: Container(
                                          child: Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "Monday, 3 Apr",
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  SizedBox(
                                                    height: 10,
                                                  ),
                                                  if (!_open2)
                                                    Row(
                                                      children: [

                                                        CircularAvatar(radius:20),
                                                        SizedBox(
                                                          width: 10,
                                                        ),

                                                        CircularAvatar(radius:20),
                                                      ],
                                                    ),
                                                ],
                                              ),
                                              Spacer(),
                                              _open2
                                                  ? Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_up_outlined))
                                                  : Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_down_outlined)),
                                            ],
                                          ),
                                        ),
                                      ),
                                      if (_open2)
                                        Column(
                                          children: [
                                            SizedBox(
                                              height: 10,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                showEditSheet(
                                                    'https://avatars0.githubusercontent.com/u/8264639?s=460&v=4',
                                                    'Espinue Platform');
                                              },
                                              child: Row(
                                                children: [

                                                  CircularAvatar(radius:20),
                                                  SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    'Espinue Platform',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  Spacer(),
                                                  Text(
                                                    '9:00am - 4:00pm',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_right))
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 8,
                                            ),
                                            Divider(color: getDividerColor(context)),
                                            SizedBox(
                                              height: 8,
                                            ),
                                            GestureDetector(
                                              onTap: () {
                                                showEditSheet(
                                                    'https://avatars0.githubusercontent.com/u/000444?s=460&v=4',
                                                    'Wendy Smith');
                                              },
                                              child: Row(
                                                children: [

                                                  CircularAvatar(radius:20),
                                                  SizedBox(
                                                    width: 8,
                                                  ),
                                                  Text(
                                                    'Wendy Smith',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 14,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  Spacer(),
                                                  Text(
                                                    '9:00am - 4:00pm',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: getTextColor(context)),
                                                    textAlign: TextAlign.start,
                                                  ),
                                                  SizedBox(
                                                    width: 5,
                                                  ),
                                                  Container(
                                                      child: Icon(Icons
                                                          .keyboard_arrow_right))
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Divider(color: getDividerColor(context)),
                                      SizedBox(
                                        height: 10,
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ],
                    )),
                    SizedBox(
                      height: 30,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  void showEditSheet(String image, String name) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () {},
              child: Column(
                children: [
                  SizedBox(
                    height: 15,
                  ),

                  CircularAvatar(radius: 35,url: image,),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    name,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'Monday, 3 April',
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: textDarkBlue),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Edit this day',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.mode_edit_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Set regular shifts',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.access_time_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Add time off',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Delete this day',
                      style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(
                      Icons.delete_outline_outlined,
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

  void showNewSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Time off',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Business closed periods',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Team Member',
                      style: TextStyle(
                          color: textDarkBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.person),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}
