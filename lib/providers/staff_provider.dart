import 'package:bookinzy/setupguide/staffs/staff_timesheet_tab.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class StaffProvider extends ChangeNotifier {
  // Existing variables
  List<ScheduleDay> days = List.generate(
    7,
        (index) => ScheduleDay(
      dayOff: 0,
      breaks: [],
      text: DateFormat('EEEE','en').format(DateTime(0, 0, index + 6)),
    ),
  );

  // New variable
  bool _specificTimesheet = false;


  List<DateTime?> _dates = [];


  List<DateTime?> get dates => _dates;

  set dates(List<DateTime?> value) {
    _dates = value;
    notifyListeners();
  }

  // Getter for specificTimesheet
  bool get specificTimesheet => _specificTimesheet;

  // Setter for specificTimesheet
  set setSpecificTimesheet(bool value) {
    _specificTimesheet = value;
    notifyListeners();
  }

  // Existing methods
  void updateDay(int index, ScheduleDay updatedDay) {
    days[index] = updatedDay;
    notifyListeners();
  }

  void resetDayOff(int index) {
    days[index].breaks.clear();
    days[index].start = null;
    days[index].end = null;
    days[index].dayOff = 1;
    notifyListeners();
  }

  void copyDayFromMonday() {
    ScheduleDay monday = days[0];
    for (int i = 1; i < days.length; i++) {
      days[i].dayOff = monday.dayOff;
      days[i].breaks = List.from(monday.breaks);
      days[i].start = monday.start;
      days[i].end = monday.end;
    }
    notifyListeners();
  }

  void resetProvider(){
    days = List.generate(
      7,
          (index) => ScheduleDay(
        dayOff: 0,
        breaks: [],
        text: DateFormat('EEEE','en').format(DateTime(0, 0, index + 6)),
      ),
    );
    _specificTimesheet =false;
    _dates = [];
    notifyListeners();
  }

}
