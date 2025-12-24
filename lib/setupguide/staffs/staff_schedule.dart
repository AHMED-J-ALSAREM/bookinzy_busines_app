import 'dart:convert';
import 'package:bookinzy/api/timesheet/add_timesheet.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/break_model.dart';
import 'package:bookinzy/setupguide/staffs/special_days_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class TeamMemberSchedule extends StatefulWidget {
  String staffId;

  TeamMemberSchedule({super.key, required this.staffId});

  @override
  _TeamMemberScheduleState createState() => _TeamMemberScheduleState();
}

class _TeamMemberScheduleState extends State<TeamMemberSchedule> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  bool _specificTimesheet = false;

  String selectedCode = "+966";

  List<ScheduleDay> days = List.generate(
      7,
      (index) => ScheduleDay(
          dayOff: 0,
          breaks: [],
          text: DateFormat('EEEE','en').format(DateTime(0, 0, index + 6))));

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
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  child: Icon(
                    Icons.close,
                    color: black,
                    size: 28,
                  ),
                ),
              ),
            ),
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
                        'weeklySchedule'.tr(),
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
                    Row(
                      children: [
                        Switch(
                            value: _specificTimesheet,
                            onChanged: (val) {
                              setState(() {
                                _specificTimesheet = val;
                              });
                            }),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'configureSpecificTimesheet'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: textDarkBlue),
                          textAlign: TextAlign.start,
                        )
                      ],
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    if (_specificTimesheet)
                      for (int i = 0; i < days.length; i++)
                        Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  days[i].text,
                                  style: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: primaryColor),
                                  textAlign: TextAlign.start,
                                ),
                                if (days[i].text == "Monday")
                                  GestureDetector(
                                    onTap: () {
                                      ScheduleDay dd = ScheduleDay.fromJson(days[0].toJson());
                                      for (int l = 1; l < days.length; l++) {
                                        days[l].copyFrom(dd);
                                      }
                                      setState(() {});
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(Icons.copy),
                                    ),
                                  ),
                                Spacer(),
                                Theme(
                                  data: ThemeData(
                                    checkboxTheme: CheckboxThemeData(
                                      visualDensity: VisualDensity.compact,
                                      materialTapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                    unselectedWidgetColor: Colors.grey,
                                  ),
                                  child: Checkbox(
                                    value: days[i].dayOff == 1 ? true : false,
                                    onChanged: (newValue) async {
                                      if (newValue!) {
                                        days[i].breaks.clear();
                                        days[i].start = null;
                                        days[i].end = null;
                                      }
                                      setState(() =>
                                          days[i].dayOff = newValue ? 1 : 0);
                                    },
                                    activeColor: primaryColor,
                                    checkColor: Colors.white,
                                  ),
                                ),
                                Flexible(
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Text(
                                      "addDayOff".tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.normal,
                                          color: textDarkBlue),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            IgnorePointer(
                              ignoring: days[i].dayOff == 1,
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 50,
                                      padding:
                                          EdgeInsets.only(left: 10, bottom: 5),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                            color: days[i].dayOff == 1
                                                ? Colors.grey.shade400
                                                : days[i].start == null
                                                    ? Colors.red
                                                    : primaryColor,
                                            width: 0.6,
                                          ),
                                          color: days[i].dayOff == 1
                                              ? Colors.grey.shade200
                                              : Colors.white),
                                      child: DropdownButton<String>(
                                        value: days[i].start,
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
                                            days[i].start = newValue;
                                          });
                                        },
                                        items: generateTimeSlots()
                                            .map((String time) {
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
                                      padding:
                                          EdgeInsets.only(left: 10, bottom: 5),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(6)),
                                          border: Border.all(
                                            color: days[i].dayOff == 1
                                                ? Colors.grey.shade400
                                                : days[i].end == null
                                                    ? Colors.red
                                                    : primaryColor,
                                            width: 0.6,
                                          ),
                                          color: days[i].dayOff == 1
                                              ? Colors.grey.shade200
                                              : Colors.white),
                                      child: DropdownButton<String>(
                                        value: days[i].end,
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
                                            days[i].end = newValue;
                                          });
                                        },
                                        items: generateTimeSlots()
                                            .map((String time) {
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
                            ),
                            if (days[i].breaks.isNotEmpty)
                              for (int j = 0; j < days[i].breaks.length; j++)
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
                                                  days[i].breaks.removeAt(j);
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
                                                      : primaryColor,
                                                  width: 0.6,
                                                ),
                                                color: false
                                                    ? Colors.grey.shade200
                                                    : Colors.white),
                                            child: DropdownButton<String>(
                                              value: days[i].breaks[j].from,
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
                                                  days[i].breaks[j].from =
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
                                                      : primaryColor,
                                                  width: 0.6,
                                                ),
                                                color: false
                                                    ? Colors.grey.shade200
                                                    : Colors.white),
                                            child: DropdownButton<String>(
                                              value: days[i].breaks[j].to,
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
                                                  days[i].breaks[j].to =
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
                                ScheduleDay day = days[i];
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
                          ],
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
                              SpecialDaysScreen(staffId: widget.staffId)));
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
                      if (_specificTimesheet == false) {
                        /* Fluttertoast.showToast(
                        msg: "Timesheet Added Success");*/

                        Navigator.of(context)
                            .pushReplacement(CupertinoPageRoute(
                                builder: (context) => SpecialDaysScreen(
                                      staffId: widget.staffId,
                                    )));
                        return;
                      }

                      print(days.map((e) => e.toJson()).toList().toString());

                      bool check = true;
                      for (var element in days) {
                        if (element.dayOff == 0) {
                          if (element.start == null) {
                            Fluttertoast.showToast(
                                msg:
                                    "pleaseEnterStartTime".tr(args: [element.text]));
                            check = false;
                            return;
                          }
                          if (element.end == null) {
                            Fluttertoast.showToast(
                                msg:
                                "pleaseEnterEndTime".tr(args: [element.text]));
                            check = false;
                            return;
                          }
                          for (var element2 in element.breaks) {
                            if (element2.from == null) {
                              Fluttertoast.showToast(
                                  msg:
                                  "pleaseEnterBreakStart".tr(args: [element.text]));
                              check = false;
                              return;
                            }
                            if (element2.to == null) {
                              Fluttertoast.showToast(
                                  msg:
                                  "pleaseEnterBreakEnd".tr(args: [element.text]));
                              check = false;
                              return;
                            }
                          }
                        }
                      }
                      if (check) {
                        bool? ch = await addTimesheet(
                            null,
                            widget.staffId,
                            jsonEncode(days
                                .map((e) {
                              return e.toApiJson();
                            })
                                .toList())
                                );
                        if (ch == null) {
                          Fluttertoast.showToast(msg: "error".tr());
                          return;
                        }
                        if (ch == false) {
                          Fluttertoast.showToast(msg: "error".tr());
                          return;
                        }
                        if (ch == true) {
                          Fluttertoast.showToast(
                              msg: "timesheetAddedSuccess".tr());
                          // Navigator.of(context).pop(true);

                              Navigator.of(context).pushReplacement(CupertinoPageRoute(
                            builder: (context) => SpecialDaysScreen(staffId:widget.staffId)));
                        }
                      }
                    },
                    style: TextButton.styleFrom(
                      elevation: 5,
                    ),
                    child:  Text('next'.tr(),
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

class TimeDropdown extends StatefulWidget {
  bool copy;
  String text;
  Null Function(String start)? updateStart;
  Null Function(String start)? updateEnd;
  Null Function(bool dayOff)? setDayOff;

  TimeDropdown(
      {super.key, required this.copy,
      required this.text,
      this.updateStart,
      this.updateEnd,
      this.setDayOff});

  @override
  _TimeDropdownState createState() => _TimeDropdownState();
}

class _TimeDropdownState extends State<TimeDropdown> {
  List<String> times = generateTimeSlots();

  String? selectedTime;
  String? selectedTime2;

  bool checkboxValue = false;

  List<Widget> breaks = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              widget.text,
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: primaryColor),
              textAlign: TextAlign.start,
            ),
            if (widget.copy)
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Icon(Icons.copy),
              ),
            Spacer(),
            Theme(
              data: ThemeData(
                checkboxTheme: CheckboxThemeData(
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                unselectedWidgetColor: Colors.grey,
              ),
              child: Checkbox(
                value: checkboxValue,
                onChanged: (newValue) async {
                  if (newValue!) {
                    breaks.clear();
                  }
                  setState(() => checkboxValue = newValue);
                },
                activeColor: primaryColor,
                checkColor: Colors.white,
              ),
            ),
            Flexible(
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Text(
                  "addDayOff".tr(),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: textDarkBlue),
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 5,
        ),
        IgnorePointer(
          ignoring: checkboxValue,
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 10, bottom: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color:
                            checkboxValue ? Colors.grey.shade400 : primaryColor,
                        width: 0.6,
                      ),
                      color:
                          checkboxValue ? Colors.grey.shade200 : Colors.white),
                  child: DropdownButton<String>(
                    value: selectedTime,
                    hint: Text("select".tr()),
                    isExpanded: true,
                    underline: SizedBox.shrink(),
                    padding: EdgeInsets.only(top: 5),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedTime = newValue;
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
              Expanded(
                child: Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 10, bottom: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color:
                            checkboxValue ? Colors.grey.shade400 : primaryColor,
                        width: 0.6,
                      ),
                      color:
                          checkboxValue ? Colors.grey.shade200 : Colors.white),
                  child: DropdownButton<String>(
                    value: selectedTime2,
                    hint: Text("select".tr()),
                    isExpanded: true,
                    underline: SizedBox.shrink(),
                    padding: EdgeInsets.only(top: 5),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedTime2 = newValue;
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
        ),
        ...breaks,
        SizedBox(
          height: 8,
        ),
        GestureDetector(
          onTap: () {
            breaks.add(Breaks(removeThis: (Widget wid) {
              breaks.remove(wid);
              setState(() {});
            }));
            setState(() {});
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                  height: 25,
                  width: 25,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle, color: Colors.black26),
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
      ],
    );
  }
}

class Breaks extends StatefulWidget {
  Function(Widget) removeThis;

  Breaks({super.key, required this.removeThis});

  @override
  _BreaksState createState() => _BreaksState();
}

class _BreaksState extends State<Breaks> {
  List<String> times = generateTimeSlots();

  String? selectedTime;
  String? selectedTime2;

  bool checkboxValue = false;

  @override
  Widget build(BuildContext context) {
    return Column(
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
                decoration:
                    BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                child: GestureDetector(
                    onTap: () {
                      widget.removeThis(widget);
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
                padding: EdgeInsets.only(left: 10, bottom: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                    border: Border.all(
                      color:
                          checkboxValue ? Colors.grey.shade400 : primaryColor,
                      width: 0.6,
                    ),
                    color: checkboxValue ? Colors.grey.shade200 : Colors.white),
                child: DropdownButton<String>(
                  value: selectedTime,
                  hint: Text("select".tr()),
                  isExpanded: true,
                  underline: SizedBox.shrink(),
                  padding: EdgeInsets.only(top: 5),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: textDarkBlue),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedTime = newValue;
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
            Expanded(
              child: Container(
                height: 50,
                padding: EdgeInsets.only(left: 10, bottom: 5),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                    border: Border.all(
                      color:
                          checkboxValue ? Colors.grey.shade400 : primaryColor,
                      width: 0.6,
                    ),
                    color: checkboxValue ? Colors.grey.shade200 : Colors.white),
                child: DropdownButton<String>(
                  value: selectedTime2,
                  hint: Text("select".tr()),
                  isExpanded: true,
                  underline: SizedBox.shrink(),
                  padding: EdgeInsets.only(top: 5),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 16,
                      fontWeight: FontWeight.normal,
                      color: textDarkBlue),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedTime2 = newValue;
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
    );
  }
}



ScheduleDay scheduleDayFromJson(String str) =>
    ScheduleDay.fromJson(json.decode(str));

String scheduleDayToJson(ScheduleDay data) => json.encode(data.toJson());

class ScheduleDay {
  int dayOff;
  String text;
  String? start;
  String? end;
  List<BreakModel> breaks;

  ScheduleDay({
    required this.dayOff,
    required this.text,
    this.start,
    this.end,
    required this.breaks,
  });

  factory ScheduleDay.fromJson(Map<String, dynamic> json) => ScheduleDay(
        dayOff: json["day_off"],
        start: json["start"],
        text: json["text"],
        end: json["end"],
        breaks: List<BreakModel>.from((json['breaks'] as List<dynamic>).map((e) => BreakModel.fromJson(e))),
      );

  Map<String, dynamic> toJson() => {
        "day_off": dayOff,
        "start": start,
        "text": text,
        "end": end,
        "breaks": breaks.map((e) => e.toJson()).toList(),
      };
  void copyFrom(ScheduleDay other) {
    start = other.start;
    end = other.end;
    dayOff = other.dayOff;
    breaks = other.breaks.map((e) => e.copy()).toList(); // Assuming BreakModel has a copy method
  }
  Map<String, dynamic> toApiJson() => {
        'day_off': dayOff,
        'start': start != null
            ? DateFormat("HH:mm",'en').format(DateFormat("hh:mm a",'en').parse(start!))
            : '',
        'end': end != null
            ? DateFormat("HH:mm",'en').format(DateFormat("hh:mm a",'en').parse(end!))
            : '',
        "breaks": breaks
                .map((e) => [
                      e.from != null
                          ? DateFormat("HH:mm",'en')
                              .format(DateFormat("hh:mm a",'en').parse(e.from!))
                          : '',
                      e.to != null
                          ? DateFormat("HH:mm",'en')
                              .format(DateFormat("hh:mm a",'en').parse(e.to!))
                          : ''
                    ])
                .toList() ??
            [],
      };
}
