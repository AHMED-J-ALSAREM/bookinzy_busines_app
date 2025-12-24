import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/break_model.dart';
import 'package:bookinzy/models/specialday_model.dart';
import 'package:bookinzy/setupguide/staffs/staff_schedule.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TimeSheetTab extends StatefulWidget {

  List<ScheduleDay> timesheetDays;
  List<SpecialdayModel> specialDays;
  bool specificTimesheet;

  Null Function(List<ScheduleDay> ss) updateTimesheetDays;
  Null Function(List<SpecialdayModel> ss) updateSpecialdays;
  Null Function(bool yn) updateSpecificTimesheet;
  TimeSheetTab({super.key, required this.timesheetDays, required this.specialDays, required this.updateTimesheetDays, required this.updateSpecialdays, required this.updateSpecificTimesheet, required this.specificTimesheet});

  @override
  _TimeSheetTabState createState() => _TimeSheetTabState();
}

class _TimeSheetTabState extends State<TimeSheetTab> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int _currentIndex = 1;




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

   List<SpecialdayModel> specialDays = widget.specialDays;


   List<ScheduleDay> days = widget.timesheetDays;

    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        SizedBox(
          height: 20,
        ),
        Row(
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
                          ? primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),

                      ),
                      border: Border.all(
                          color: _currentIndex == 1
                              ? primaryColor
                              : Colors.grey.shade400,
                          width: 1,
                          strokeAlign:
                          BorderSide.strokeAlignInside)),
                  padding: EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Text(
                    "weekly_schedule".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: _currentIndex == 1
                            ? Colors.white
                            : primaryColor,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
            SizedBox(width: 5,),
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
                          ? primaryColor
                          : Colors.transparent,
                      borderRadius: BorderRadius.all(
                        Radius.circular(20),

                      ),
                      border: Border.all(
                          color: _currentIndex == 2
                              ? primaryColor
                              : Colors.grey.shade400,
                          width: 1,
                          strokeAlign:
                          BorderSide.strokeAlignInside)),
                  padding: EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Text(
                    "special_days".tr(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: _currentIndex == 2
                            ? Colors.white
                            : primaryColor,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
          ],
        ),
        Expanded(
          child: _currentIndex == 1
              ? Container(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Switch(
                          value: widget.specificTimesheet,
                          onChanged: (val) {
                           widget.updateSpecificTimesheet(val);
                          }),
                      SizedBox(
                        width: 10,
                      ),
                      Text(
                        'configure_specific_timesheet'.tr(),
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
                  if (widget.specificTimesheet)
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
                                    widget.updateTimesheetDays(days);
                                    setState(() {

                                    });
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

                                    days[i].dayOff = newValue ? 1 : 0;

                                    widget.updateTimesheetDays(days);
                                    setState(() {

                                    });
                                  },
                                  activeColor: primaryColor,
                                  checkColor: Colors.white,
                                ),
                              ),
                              Flexible(
                                child: Padding(
                                  padding: const EdgeInsets.all(6.0),
                                  child: Text(
                                    "add_day_off".tr(),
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
                                          days[i].start = newValue;

                                          widget.updateTimesheetDays(days);
                                          setState(() {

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
                                          days[i].end = newValue;

                                          widget.updateTimesheetDays(days);
                                          setState(() {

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

                                                widget.updateTimesheetDays(days);
                                                setState(() {

                                                });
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
                                                days[i].breaks[j].from =
                                                    newValue;

                                                widget.updateTimesheetDays(days);
                                                setState(() {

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

                                                days[i].breaks[j].to =
                                                    newValue;

                                                widget.updateTimesheetDays(days);
                                                setState(() {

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

                              widget.updateTimesheetDays(days);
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
                                  "add_break".tr(),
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
          )
              : Container(
            child: SingleChildScrollView(
              child: Column(
                children: [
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
                              "special_day".tr(),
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
                                decoration:
                                BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                                child: GestureDetector(
                                    onTap: () {
                                      specialDays.removeAt(i);

                                      widget.updateSpecialdays(specialDays);
                                      setState(() {

                                      });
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
                          child:
                          NormalTextField(
                            controller: TextEditingController(text: specialDays[i].date),
                            onTap: () async {
                              List<DateTime?>? results = await showCalendarDatePicker2Dialog(
                                context: context,
                                config: CalendarDatePicker2WithActionButtonsConfig(),
                                dialogSize: const Size(325, 400),
                                value: [],
                                borderRadius: BorderRadius.circular(15),
                              );

                              if (results != null) {
                                if (results.isNotEmpty) {
                                  if (results.first != null) {
                                    specialDays[i].date =
                                        results.first!.toString().substring(0, 11);

                                    widget.updateSpecialdays(specialDays);
                                    setState(() {

                                    });
                                  }
                                }
                              }
                            },
                            readOnly: true,
                            hintText: 'select_date'.tr(),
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
                                    borderRadius: BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(
                                      color: false ? Colors.grey.shade400 :specialDays[i].start==null?Colors.red: primaryColor,
                                      width: 0.6,
                                    ),
                                    color: false ? Colors.grey.shade200 : Colors.white),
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

                                      specialDays[i].start = newValue;

                                      widget.updateSpecialdays(specialDays);
                                      setState(() {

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
                            SizedBox(width: 2,),
                            Expanded(
                              child: Container(
                                height: 50,
                                padding: EdgeInsets.only(left: 10, bottom: 5),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(
                                      color:
                                      false ? Colors.grey.shade400 : specialDays[i].end==null?Colors.red:primaryColor,
                                      width: 0.6,
                                    ),
                                    color: false ? Colors.grey.shade200 : Colors.white),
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

                                      specialDays[i].end = newValue;

                                      widget.updateSpecialdays(specialDays);
                                      setState(() {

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
                        if(specialDays[i].breaks!=null)
                          for(int j = 0;j<specialDays[i].breaks!.length;j++)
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
                                        decoration:
                                        BoxDecoration(shape: BoxShape.circle, color: Colors.red),
                                        child: GestureDetector(
                                            onTap: () {
                                              specialDays[i].breaks!.removeAt(j);

                                              widget.updateSpecialdays(specialDays);
                                              setState(() {

                                              });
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
                                              false ? Colors.grey.shade400 : specialDays[i].breaks![j].from==null?Colors.red:primaryColor,
                                              width: 0.6,
                                            ),
                                            color: false ? Colors.grey.shade200 : Colors.white),
                                        child: DropdownButton<String>(
                                          value: specialDays[i].breaks![j].from,
                                          hint: Text("from".tr()),
                                          isExpanded: true,
                                          underline: SizedBox.shrink(),
                                          padding: EdgeInsets.only(top: 5),
                                          style: TextStyle(fontFamily: "ReadexPro",
                                              fontSize: 16,
                                              fontWeight: FontWeight.normal,
                                              color: textDarkBlue),
                                          onChanged: (String? newValue) {

                                              specialDays[i].breaks![j].from = newValue;

                                              widget.updateSpecialdays(specialDays);
                                              setState(() {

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
                                    SizedBox(width: 2,),
                                    Expanded(
                                      child: Container(
                                        height: 50,
                                        padding: EdgeInsets.only(left: 10, bottom: 5),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(6)),
                                            border: Border.all(
                                              color:
                                              false ? Colors.grey.shade400 :specialDays[i].breaks![j].to==null?Colors.red: primaryColor,
                                              width: 0.6,
                                            ),
                                            color: false ? Colors.grey.shade200 : Colors.white),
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

                                              specialDays[i].breaks![j].to = newValue;

                                              widget.updateSpecialdays(specialDays);
                                              setState(() {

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
                            List<BreakModel> b = day.breaks??[];
                            b = b..add(BreakModel());
                            day.breaks=b;



                            widget.updateSpecialdays(specialDays);
                            setState(() {

                            });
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
                                "add_break".tr(),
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

                          widget.updateSpecialdays(specialDays);
                          setState(() {

                          });
                        },
                        style: TextButton.styleFrom(
                            elevation: 5, backgroundColor: primaryColor),
                        child: Text('add_special_day'.tr(),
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
      ],
    );
  }

  List<String> generateTimeSlots() {
    List<String> timeSlots = [];
    for (int hour = 0; hour < 24; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        String hourString = (hour % 12).toString().padLeft(2, '0');
        String minuteString = minute.toString().padLeft(2, '0');
        String amPm = hour < 12 ? 'AM' : 'PM';
        timeSlots.add('$hourString:$minuteString $amPm');
      }
    }
    return timeSlots;
  }

}
