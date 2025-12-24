import 'dart:convert';

import 'package:bookinzy/api/specialdays/add_special_days.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/setupguide/staffs/holidays_screen.dart';
import 'package:bookinzy/widgets/close_button.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:bookinzy/models/specialday_model.dart';
import 'package:bookinzy/models/break_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SpecialDaysScreen extends StatefulWidget {
  String staffId;

  SpecialDaysScreen({super.key, required this.staffId});

  @override
  _SpecialDaysScreenState createState() => _SpecialDaysScreenState();
}

class _SpecialDaysScreenState extends State<SpecialDaysScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  List<SpecialdayModel> specialDays = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: evenLightPurple,
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
          ),
          Align(
            alignment: AlignmentDirectional(1.00, 0.00),
            child: ClossGoButton(context: context),
          ),
          Divider(),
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
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'specialDays'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: textDarkBlue),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    for (int i = 0; i < specialDays.length; i++)
                      Column(
                        children: [
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            children: [
                              Text(
                                "specialDay".tr(),
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: primaryColor),
                                textAlign: TextAlign.start,
                              ),
                              Spacer(),
                              Container(
                                  height: 22,
                                  width: 22,
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.red),
                                  child: GestureDetector(
                                      onTap: () {
                                        specialDays.removeAt(i);
                                        setState(() {});
                                      },
                                      child: Icon(
                                        Icons.close,
                                        color: Colors.white,
                                        size: 18,
                                      )))
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 50,
                            child: NormalTextField(
                              controller: TextEditingController(
                                  text: specialDays[i].date),
                              onTap: () async {
                                List<DateTime?>? results =
                                    await showCalendarDatePicker2Dialog(
                                  context: context,
                                  config:
                                      CalendarDatePicker2WithActionButtonsConfig(),
                                  dialogSize: const Size(325, 400),
                                  value: [],
                                  borderRadius: BorderRadius.circular(15),
                                );

                                if (results != null) {
                                  if (results.isNotEmpty) {
                                    if (results.first != null) {
                                      specialDays[i].date = results.first!
                                          .toString()
                                          .substring(0, 11);
                                      setState(() {});
                                    }
                                  }
                                }
                              },
                              hintText: 'selectDateHint'.tr(),
                              readOnly: true,
                              prefixIcon: Icon(
                                Icons.calendar_month,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 50,
                                  padding: EdgeInsets.only(left: 10, bottom: 5),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(6)),
                                      border: Border.all(
                                        color: false
                                            ? Colors.grey.shade400
                                            : specialDays[i].start == null
                                                ? Colors.red
                                                : primaryColor,
                                        width: 0.6,
                                      ),
                                      color: false
                                          ? Colors.grey.shade200
                                          : Colors.white),
                                  child: DropdownButton<String>(
                                    value: specialDays[i].start,
                                    hint: Text("start".tr()),
                                    isExpanded: true,
                                    underline: SizedBox.shrink(),
                                    padding: EdgeInsets.only(top: 5),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal,
                                        color: textDarkBlue),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        specialDays[i].start = newValue;
                                      });
                                    },
                                    items: times.map((String time) {
                                      return DropdownMenuItem<String>(
                                        value: time,
                                        child: Text(time),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 2,
                              ),
                              Expanded(
                                child: Container(
                                  height: 50,
                                  padding: EdgeInsets.only(left: 10, bottom: 5),
                                  decoration: BoxDecoration(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(6)),
                                      border: Border.all(
                                        color: false
                                            ? Colors.grey.shade400
                                            : specialDays[i].end == null
                                                ? Colors.red
                                                : primaryColor,
                                        width: 0.6,
                                      ),
                                      color: false
                                          ? Colors.grey.shade200
                                          : Colors.white),
                                  child: DropdownButton<String>(
                                    value: specialDays[i].end,
                                    hint: Text("end".tr()),
                                    isExpanded: true,
                                    underline: SizedBox.shrink(),
                                    padding: EdgeInsets.only(top: 5),
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 16,
                                        fontWeight: FontWeight.normal,
                                        color: textDarkBlue),
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        specialDays[i].end = newValue;
                                      });
                                    },
                                    items: times.map((String time) {
                                      return DropdownMenuItem<String>(
                                        value: time,
                                        child: Text(time),
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          if (specialDays[i].breaks != null)
                            for (int j = 0;
                                j < specialDays[i].breaks!.length;
                                j++)
                              Column(
                                children: [
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Row(
                                    children: [
                                      Text(
                                        "breaks".tr(),
                                        style: TextStyle(fontFamily: "ReadexPro",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.red.shade400),
                                        textAlign: TextAlign.start,
                                      ),
                                      Spacer(),
                                      Container(
                                          height: 22,
                                          width: 22,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.red),
                                          child: GestureDetector(
                                              onTap: () {
                                                specialDays[i]
                                                    .breaks!
                                                    .removeAt(j);
                                                setState(() {});
                                              },
                                              child: Icon(
                                                Icons.close,
                                                color: Colors.white,
                                                size: 18,
                                              )))
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          height: 50,
                                          padding: EdgeInsets.only(
                                              left: 10, bottom: 5),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(6)),
                                              border: Border.all(
                                                color: false
                                                    ? Colors.grey.shade400
                                                    : specialDays[i]
                                                                .breaks![j]
                                                                .from ==
                                                            null
                                                        ? Colors.red
                                                        : primaryColor,
                                                width: 0.6,
                                              ),
                                              color: false
                                                  ? Colors.grey.shade200
                                                  : Colors.white),
                                          child: DropdownButton<String>(
                                            value:
                                                specialDays[i].breaks![j].from,
                                            hint: Text("from".tr()),
                                            isExpanded: true,
                                            underline: SizedBox.shrink(),
                                            padding: EdgeInsets.only(top: 5),
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 16,
                                                fontWeight: FontWeight.normal,
                                                color: textDarkBlue),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                specialDays[i].breaks![j].from =
                                                    newValue;
                                              });
                                            },
                                            items: times.map((String time) {
                                              return DropdownMenuItem<String>(
                                                value: time,
                                                child: Text(time),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 2,
                                      ),
                                      Expanded(
                                        child: Container(
                                          height: 50,
                                          padding: EdgeInsets.only(
                                              left: 10, bottom: 5),
                                          decoration: BoxDecoration(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(6)),
                                              border: Border.all(
                                                color: false
                                                    ? Colors.grey.shade400
                                                    : specialDays[i]
                                                                .breaks![j]
                                                                .to ==
                                                            null
                                                        ? Colors.red
                                                        : primaryColor,
                                                width: 0.6,
                                              ),
                                              color: false
                                                  ? Colors.grey.shade200
                                                  : Colors.white),
                                          child: DropdownButton<String>(
                                            value: specialDays[i].breaks![j].to,
                                            hint: Text("to".tr()),
                                            isExpanded: true,
                                            underline: SizedBox.shrink(),
                                            padding: EdgeInsets.only(top: 5),
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 16,
                                                fontWeight: FontWeight.normal,
                                                color: textDarkBlue),
                                            onChanged: (String? newValue) {
                                              setState(() {
                                                specialDays[i].breaks![j].to =
                                                    newValue;
                                              });
                                            },
                                            items: times.map((String time) {
                                              return DropdownMenuItem<String>(
                                                value: time,
                                                child: Text(time),
                                              );
                                            }).toList(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                          SizedBox(
                            height: 8,
                          ),
                          GestureDetector(
                            onTap: () {
                              SpecialdayModel day = specialDays[i];
                              List<BreakModel> b = day.breaks ?? [];
                              b = b..add(BreakModel());
                              day.breaks = b;

                              setState(() {});
                            },
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                    height: 25,
                                    width: 25,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.black26),
                                    child: Center(
                                      child: Icon(
                                        Icons.add,
                                        color: Colors.white,
                                        size: 25,
                                      ),
                                    )),
                                SizedBox(
                                  width: 5,
                                ),
                                Text(
                                  "addBreak".tr(),
                                  style: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey),
                                  textAlign: TextAlign.start,
                                )
                              ],
                            ),
                          ),
                          Divider(),
                        ],
                      ),
                    SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        TextButton(
                          onPressed: () async {
                            specialDays.add(SpecialdayModel());
                            setState(() {});
                          },
                          style: TextButton.styleFrom(
                              elevation: 5, backgroundColor: primaryColor),
                          child: Text('addSpecialDay'.tr(),
                              style:
                                  TextStyle(fontSize: 16, color: Colors.white)),
                        ),
                        Spacer(),
                      ],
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
          Divider(),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
                  child: TextButton(
                    onPressed: () async {
                      Navigator.of(context).pushReplacement(CupertinoPageRoute(
                          builder: (context) =>
                              HolidaysScreen(staffId: widget.staffId)));
                    },
                    style: TextButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Colors.transparent,
                        side: BorderSide(width: 0.1)),
                    child: Text('skip'.tr(),
                        style: TextStyle(fontSize: 18, color: textDarkBlue)),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
                  child: TextButton(
                    onPressed: () async {
                      if (specialDays.isEmpty) {
                        Fluttertoast.showToast(msg: "pleaseAddASpecialDay".tr());

                        return;
                      }

                      bool check = true;
                      for (var element in specialDays) {
                        if (element.date == null) {
                          Fluttertoast.showToast(msg: "pleaseEnterDate".tr());
                          check = false;
                          return;
                        }

                        if (element.start == null) {
                          Fluttertoast.showToast(
                              msg: "pleaseEnterStartTimeForDay".tr());
                          check = false;
                          return;
                        }
                        if (element.end == null) {
                          Fluttertoast.showToast(
                              msg: "pleaseEnterEndTimeForDay".tr());
                          check = false;
                          return;
                        }

                        for (var element2 in element.breaks ?? []) {
                          if (element2.from == null) {
                            Fluttertoast.showToast(
                                msg: "pleaseEnterBreakStart".tr());
                            check = false;
                            return;
                          }
                          if (element2.to == null) {
                            Fluttertoast.showToast(
                                msg: "pleaseEnterBreakTo".tr());
                            check = false;
                            return;
                          }
                        }
                      }
                      if (check == true) {
                        for (var element in specialDays) {
                          addSpecialDay(null, widget.staffId,
                              jsonEncode(element), element.date!);
                        }
                        Fluttertoast.showToast(
                            msg: "specialDaysAddedSuccess".tr());

                        Navigator.of(context)
                            .pushReplacement(CupertinoPageRoute(
                                builder: (context) => HolidaysScreen(
                                      staffId: widget.staffId,
                                    )));
                      }
                    },
                    style: TextButton.styleFrom(
                      elevation: 5,
                    ),
                    child: Text('next'.tr(),
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
    );
  }
}
