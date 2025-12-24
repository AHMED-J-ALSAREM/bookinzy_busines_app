import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:syncfusion_flutter_charts/charts.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  _ReportsScreenState createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  int _currentIndex = 1;

  final bool _open = false;
  final bool _open2 = false;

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
      /* floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            showNewSheet();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18)),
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
      ),*/
      body: Column(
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
                    Navigator.of(context).pop();
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      child: Icon(
                        Icons.arrow_back,
                        color: black,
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
                      style: appFont(context,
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
                        color: black,
                      ),
                    ),
                  ),
                ),
              ),*/
            ],
          ),
          Divider(),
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
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Text(
                      'Reports',
                      style: appFont(context,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: getTextColor(context)),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Row(
                      children: [
                        /* Text(
                          '1 - 7 April, 2023',
                          style: appFont(context,
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        ),
                        Icon(Icons.keyboard_arrow_down_outlined)*/
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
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
                                          ? getTextColor(context)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(20),
                                      ),
                                      border: Border.all(
                                          color: _currentIndex == 1
                                              ? getTextColor(context)
                                              : getDividerColor(context),
                                          width: 1,
                                          strokeAlign:
                                              BorderSide.strokeAlignInside)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  child: Text(
                                    "Dashboard Live",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: _currentIndex == 1
                                            ? getCardColor(context)
                                            : getTextColor(context),
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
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
                                          ? getTextColor(context)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.all(
                                        Radius.circular(20),
                                      ),
                                      border: Border.all(
                                          color: _currentIndex == 2
                                              ? getTextColor(context)
                                              : getDividerColor(context),
                                          width: 1,
                                          strokeAlign:
                                              BorderSide.strokeAlignInside)),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  child: Text(
                                    "Reports",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: _currentIndex == 2
                                            ? getCardColor(context)
                                            : getTextColor(context),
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
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Appointments',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(
                                                    Icons
                                                        .arrow_drop_down_outlined,
                                                    size: 25,
                                                    color: Colors.red),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '-100% previous day',
                                                    style: appFont(context, 
                                                            color: Colors.red,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Completed'.tr(),
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'notCompleted'.tr(),
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Cancelled',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Not Show',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Online Appointments',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0 (0%)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.remove,
                                                    size: 25,
                                                    color: getTextColor(context)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '0% previous day',
                                                    style: appFont(context, 
                                                            color: getTextColor(context),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'completed'.tr(),
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'notCompleted'.tr(),
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Cancelled',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Not Show',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Occupancy',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0 (0%)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.remove,
                                                    size: 25,
                                                    color: getTextColor(context)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '0% previous day',
                                                    style: appFont(context, 
                                                            color: getTextColor(context),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Working Hours',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Booked Hours',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Non Booked Hours',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Sales',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0 (0%)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.remove,
                                                    size: 25,
                                                    color: getTextColor(context)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '0% previous day',
                                                    style: appFont(context, 
                                                            color: getTextColor(context),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Services',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Extra Services',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Average Sales',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0 (0%)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.remove,
                                                    size: 25,
                                                    color: getTextColor(context)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '0% previous day',
                                                    style: appFont(context, 
                                                            color: getTextColor(context),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Sales count',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Avg. Services',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Avg. Extra Services',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Client Retention (Sales)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Text(
                                              '0 (0%)',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 24),
                                            ),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(Icons.remove,
                                                    size: 25,
                                                    color: getTextColor(context)),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15.0),
                                                  child: Text(
                                                    '0% previous day',
                                                    style: appFont(context, 
                                                            color: getTextColor(context),
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            fontSize: 12),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Returning',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'New',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                Text(
                                                  'Walk-IN',
                                                  style: appFont(context, 
                                                          color: Colors.grey,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 12),
                                                ),
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  '0 (0%)',
                                                  style: appFont(context, 
                                                          color: getTextColor(context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 15),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Appointments',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Container(
                                                child: SfCartesianChart(
                                                    series: <CartesianSeries>[
                                                  HistogramSeries<
                                                      ChartSampleData, num>(
                                                    dataSource: <ChartSampleData>[
                                                      ChartSampleData(
                                                          x: 1.0, yValue: 10),
                                                      ChartSampleData(
                                                          x: 2.0, yValue: 20),
                                                      ChartSampleData(
                                                          x: 3.0, yValue: 30),
                                                      ChartSampleData(
                                                          x: 4.0, yValue: 40),
                                                      ChartSampleData(
                                                          x: 5.0, yValue: 50),
                                                      ChartSampleData(
                                                          x: 6.0, yValue: 60),
                                                      ChartSampleData(
                                                          x: 7.0, yValue: 70),
                                                      ChartSampleData(
                                                          x: 8.0, yValue: 80),
                                                      ChartSampleData(
                                                          x: 9.0, yValue: 90),
                                                    ],
                                                    yValueMapper:
                                                        (ChartSampleData sales,
                                                                _) {
                                                          final value = sales.yValue;
                                                          if (value == null) return 0;
                                                          return value.toDouble();
                                                        },
                                                    xAxisName: "Sal",
                                                    binInterval: 20,
                                                    showNormalDistributionCurve:
                                                        true,
                                                    curveColor:
                                                        const Color.fromRGBO(
                                                            192, 108, 132, 1),
                                                    borderWidth: 3,
                                                  ),
                                                ])),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                            vertical: 10, horizontal: 10),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 25),
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                                color: getDividerColor(context),
                                                width: 1)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Sales Chart',
                                              style: appFont(context, 
                                                      color: getTextColor(context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16),
                                            ),
                                            Container(
                                                child: SfCartesianChart(
                                                    series: <CartesianSeries>[
                                                  HistogramSeries<
                                                      ChartSampleData, num>(
                                                    dataSource: <ChartSampleData>[
                                                      ChartSampleData(
                                                          x: 1.0, yValue: 10),
                                                      ChartSampleData(
                                                          x: 2.0, yValue: 20),
                                                      ChartSampleData(
                                                          x: 3.0, yValue: 30),
                                                      ChartSampleData(
                                                          x: 4.0, yValue: 40),
                                                      ChartSampleData(
                                                          x: 5.0, yValue: 50),
                                                      ChartSampleData(
                                                          x: 6.0, yValue: 60),
                                                      ChartSampleData(
                                                          x: 7.0, yValue: 70),
                                                      ChartSampleData(
                                                          x: 8.0, yValue: 80),
                                                      ChartSampleData(
                                                          x: 9.0, yValue: 90),
                                                    ],
                                                    yValueMapper:
                                                        (ChartSampleData sales,
                                                                _) {
                                                          final value = sales.yValue;
                                                          if (value == null) return 0;
                                                          return value.toDouble();
                                                        },
                                                    xAxisName: "Sal",
                                                    binInterval: 20,
                                                    showNormalDistributionCurve:
                                                        true,
                                                    curveColor:
                                                        const Color.fromRGBO(
                                                            192, 108, 132, 1),
                                                    borderWidth: 3,
                                                  ),
                                                ])),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : Container(
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Monitor your overall finances including sales, refunds, taxes, payments and more.',
                                          style: appFont(context,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Finances',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget('Finances Summary'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Payments Summary'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          'Payments transactions'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Taxes Summary'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Service Charges'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Tips Collected'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Discount Summary'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Outstanding Summary'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget('Outstanding Sales'),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Sales',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget("Sales by item"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by type"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by service"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by location"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by channel"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by client"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by staff"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by hour"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by hour of day"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by month"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by quarter"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Sales by year"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(":Sales by log"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Coupons',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget("All Coupons"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Outstanding Coupons"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Coupon time used"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Gifts Cards',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget("All Gift cards"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          "Gift cards oustanding balance"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          "Gift vards spent balance"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          "Gift cards left over balance"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Deposits',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget(
                                          "Deposits Oustanding balance"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Deposits activity"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Appointments',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget("Appointments list"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Appointments summary"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          "Appointments cancellations"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Clients',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget("Clients list"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Clients retention"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(-1.00, 0.00),
                                        child: Text(
                                          'Team',
                                          style: appFont(context,
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: getTextColor(context)),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      reportsItemWidget(
                                          "Team members working hours"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Team member time off"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget("Tips by team member"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                      reportsItemWidget(
                                          "Team member payment summary"),
                                      Divider(
                                        color: getDividerColor(context),
                                        thickness: 0.5,
                                      ),
                                    ],
                                  ),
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
    );
  }

  Widget reportsItemWidget(String text) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        margin: EdgeInsets.only(left: 0.0, right: 20.0, top: 5.0, bottom: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              text,
              style: appFont(context, 
                      color: getTextColor(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: getTextColor(context),
              size: 18,
            )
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
                  CircularAvatar(
                    radius: 35,
                    url: image,
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    name,
                    style: appFont(context,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: getTextColor(context)),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'Monday, 3 April',
                    style: appFont(context,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: getTextColor(context)),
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
                          color: getTextColor(context),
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
                          color: getTextColor(context),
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
                          color: getTextColor(context),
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
                  color: getTextColor(context),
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
                          color: getTextColor(context),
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
                          color: getTextColor(context),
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
                          color: getTextColor(context),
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
                  color: getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}

class ChartSampleData {
  /// Holds the datapoint values like x, y, etc.,
  ChartSampleData(
      {required this.x,
      this.y,
      this.xValue,
      this.yValue,
      this.secondSeriesYValue,
      this.thirdSeriesYValue,
      this.pointColor,
      this.size,
      this.text,
      this.open,
      this.close,
      this.low,
      this.high,
      this.volume});

  /// Holds x value of the datapoint
  final double x;

  /// Holds y value of the datapoint
  final num? y;

  /// Holds x value of the datapoint
  final dynamic xValue;

  /// Holds y value of the datapoint
  final num? yValue;

  /// Holds y value of the datapoint(for 2nd series)
  final num? secondSeriesYValue;

  /// Holds y value of the datapoint(for 3nd series)
  final num? thirdSeriesYValue;

  /// Holds point color of the datapoint
  final Color? pointColor;

  /// Holds size of the datapoint
  final num? size;

  /// Holds datalabel/text value mapper of the datapoint
  final String? text;

  /// Holds open value of the datapoint
  final num? open;

  /// Holds close value of the datapoint
  final num? close;

  /// Holds low value of the datapoint
  final num? low;

  /// Holds high value of the datapoint
  final num? high;

  /// Holds open value of the datapoint
  final num? volume;
}
