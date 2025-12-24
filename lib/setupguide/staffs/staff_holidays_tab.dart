import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/providers/staff_provider.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StaffHolidaysTab extends StatefulWidget {

  const StaffHolidaysTab({super.key});

  @override
  _StaffHolidaysTabState createState() => _StaffHolidaysTabState();
}

class _StaffHolidaysTabState extends State<StaffHolidaysTab> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final bool _allowLogin = false;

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


    final staffProvider = Provider.of<StaffProvider>(context);
    final List<DateTime?> dates = staffProvider.dates;

    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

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
                      'holidays'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: textDarkBlue),
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.width,
                    child: CalendarDatePicker2(
                      config: CalendarDatePicker2Config(
                          calendarType: CalendarDatePicker2Type.multi,
                          dayTextStyle: TextStyle(fontSize: 16),
                          weekdayLabelTextStyle: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.w600),
                          controlsTextStyle: TextStyle(fontSize: 20),
                          selectedDayHighlightColor: primaryColor,
                          centerAlignModePicker: true),
                      value: dates,
                      onValueChanged: (dates) {
                        staffProvider.dates = dates;

                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        /*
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
                      Navigator.of(context).pop();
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
                      if (_dates.isEmpty) {
                        Fluttertoast.showToast(
                            msg: "pleaseSelectADate".tr(),
                            backgroundColor: Colors.red);
                        return;
                      }
                      for (var element in _dates) {
                        addHolidays(null, widget.staffId,
                            element.toString().substring(0, 11));
                      }
                      Fluttertoast.showToast(msg: "holidaysAddedSuccess".tr());
                      Navigator.of(context).pop();

//                       Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>StaffScheduleScreen()));
                    },
                    style: TextButton.styleFrom(
                      elevation: 5,
                    ),
                    child: Text('done'.tr(),
                        style: TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 5,
          ),
          */
      ],
    );
  }
}
