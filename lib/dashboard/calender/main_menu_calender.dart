import 'package:bookinzy/api/appointments/get_appointments_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment.dart';
import 'package:bookinzy/dashboard/calender/appointments_bottom_sheet.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/new_appointment.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/auto_loading_list.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/text_direction.dart';
import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainMenuCalender extends StatefulWidget {
  const MainMenuCalender({super.key});

  @override
  _MainMenuCalenderState createState() => _MainMenuCalenderState();
}

class _MainMenuCalenderState extends State<MainMenuCalender> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int _currentIndex = 3;

  DateTime? selectedDate;
  EventController<List<AppointmentModel>> _eventController = EventController();
  EventController<AppointmentModel> _dayEventController = EventController();

  List<StaffModel> selectedStaff = [];

  List<AppointmentModel>? apiAppointments;
  List<AppointmentModel>? allApiAppointments;
  GlobalKey<DayViewState> state = GlobalKey();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppointmentProvider>(context, listen: false)
          .initializeData(null);
    });
    getAppointments();

    super.initState();
  }

  void loadAppointmentsForDate(DateTime date) {
    // Example appointments (replace with API data if needed)

    print(date.toIso8601String());
    // Clear previous events
    _dayEventController = EventController();

    if (apiAppointments == null) return;

    List<AppointmentModel> dayAppointments = apiAppointments!
        .where((element) =>
            element.startsAt != null &&
            formatSecondsToDateTime(element.startsAt!).getDayDifference(date) ==
                0)
        .toList();

    // Add combined events
    for (var appointment in dayAppointments) {
      print(appointment.id);

      if (appointment.startsAt == null ||
          appointment.endsAt == null ||
          appointment.id == null) continue;

      bool isShort = DateTime(1992, 1, 1,
                          formatSecondsToDateTime(appointment.endsAt!).hour)
                      .getTotalMinutes -
                  DateTime(1992, 1, 1,
                          formatSecondsToDateTime(appointment.startsAt!).hour)
                      .getTotalMinutes <
              30
          ? true
          : false;

      _dayEventController.add(CalendarEventData<AppointmentModel>(
          title: appointment.id!.toString(),
          date: formatSecondsToDateTime(appointment.startsAt!),
          startTime: DateTime(
              1992, 1, 1, formatSecondsToDateTime(appointment.startsAt!).hour),
          endTime: DateTime(
              1992,
              1,
              1,
              formatSecondsToDateTime(appointment.endsAt!).hour,
              isShort ? 30 : 0),
          event: appointment));
      print(formatSecondsToDateTime(appointment.startsAt!).toIso8601String());
    }

    /* for (var appointment in weekAppointments) {


      _eventController.add(CalendarEventData<List<AppointmentModel>>(
        title: appointment.id!.toString(),
        date: formatSecondsToDateTime(appointment.startsAt!),
        startTime: formatSecondsToDateTime(appointment.startsAt!),
        endTime: formatSecondsToDateTime(appointment.startsAt!).add(Duration(hours: 1)),
      ));
      print(formatSecondsToDateTime(appointment.startsAt!).toIso8601String());
    }*/
    if (mounted) setState(() {});
  }

  void loadAppointmentsForWeek(DateTime date) {
    // Example appointments (replace with API data if needed)

    print(date.toIso8601String());
    // Clear previous events
    _eventController = EventController();

    if (apiAppointments == null) return;

    List<AppointmentModel> weekAppointments = apiAppointments!.where((element) {
      if (element.startsAt == null) return false;
      if (formatSecondsToDateTime(element.startsAt!).isAfter(date)) {
        if (formatSecondsToDateTime(element.startsAt!)
            .isBefore(date.add(Duration(days: 7)))) {
          return true;
        } else {
          return false;
        }
      } else {
        return false;
      }
    }).toList();

    Map<String, List<AppointmentModel>> groupedAppointments = {};
    for (var appointment in weekAppointments) {
      if (appointment.startsAt == null) continue;
      DateTime dat = formatSecondsToDateTime(appointment.startsAt!);

      String key = "${dat.year}-${dat.month}-${dat.day}-${dat.hour}";
      groupedAppointments.putIfAbsent(key, () => []).add(appointment);
    }

    // Add combined events
    groupedAppointments.forEach((key, appointmentGroup) {
      AppointmentModel appointment = appointmentGroup.first;
      if (appointment.startsAt == null || appointment.id == null) return;

      _eventController.add(CalendarEventData<List<AppointmentModel>>(
          title: appointment.id!.toString(),
          date: formatSecondsToDateTime(appointment.startsAt!),
          startTime: DateTime(
              1992, 1, 1, formatSecondsToDateTime(appointment.startsAt!).hour),
          endTime: DateTime(1992, 1, 1,
              formatSecondsToDateTime(appointment.startsAt!).hour + 1),
          event: appointmentGroup));
      print(formatSecondsToDateTime(appointment.startsAt!).toIso8601String());
    });

    /* for (var appointment in weekAppointments) {


      _eventController.add(CalendarEventData<List<AppointmentModel>>(
        title: appointment.id!.toString(),
        date: formatSecondsToDateTime(appointment.startsAt!),
        startTime: formatSecondsToDateTime(appointment.startsAt!),
        endTime: formatSecondsToDateTime(appointment.startsAt!).add(Duration(hours: 1)),
      ));
      print(formatSecondsToDateTime(appointment.startsAt!).toIso8601String());
    }*/
    if (mounted) setState(() {});
  }

  void getWeekEventData() {
    _eventController = EventController();

    // Add dummy event data (optional but ensures eventTileBuilder triggers)
    _eventController.add(CalendarEventData(
      title: 'Dummy Event',
      date: DateTime.now(),
      startTime: DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day, 1, 0),
      endTime: DateTime(
          DateTime.now().year, DateTime.now().month, DateTime.now().day, 2, 0),
    ));
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getAppointments() async {
    // Fetch the appointments data
    apiAppointments = (await getAppointmentApi()) ?? [];
    allApiAppointments = (await getAppointmentApi()) ?? [];
    print(apiAppointments?.length);
    if (mounted) setState(() {});
    loadAppointmentsForWeek(DateTime.now());
    loadAppointmentsForDate(DateTime.now());
    // reloadFilters();
  }

  void sortAppointmentsWithStaff() {
    if (allApiAppointments == null) return;

    if (selectedStaff.isNotEmpty) {
      apiAppointments = allApiAppointments!
          .where((element) =>
              selectedStaff.map((e) => e.id).toList().contains(element.staffId))
          .toList();
      if (mounted) setState(() {});

      loadAppointmentsForWeek(DateTime.now());
      loadAppointmentsForDate(DateTime.now());
    } else {
      apiAppointments = allApiAppointments;
      if (mounted) setState(() {});

      loadAppointmentsForWeek(DateTime.now());
      loadAppointmentsForDate(DateTime.now());
    }
  }

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;

    List<StaffModel> staffs = Provider.of<AppointmentProvider>(context).staffs;
    print(staffs.length);
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
      floatingActionButton: Row(
        children: [
          if (selectedDate != null)
            if (_currentIndex > 1)
              if (apiAppointments
                      ?.where((element) => (formatSecondsToDateTime(
                                  /*int.tryParse(*/
                                  element.startsAt /*??"0")*/ ?? 0)
                              .getDayDifference(selectedDate!) <
                          1))
                      .isNotEmpty ??
                  false)
                SizedBox(
                  width: 120,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextButton(
                      onPressed: () {
                        List<AppointmentModel> appointments = apiAppointments
                                ?.where(
                                  (element) =>
                                      formatSecondsToDateTime(
                                              element.startsAt ?? 0)
                                          .getDayDifference(selectedDate!) <
                                      1,
                                )
                                .toList() ??
                            [];
                        if (appointments.isEmpty) {
                          showToast(context, "No Appointments Found");
                        } else {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (_) => DailyCalendarBottomSheet(
                                appointments: appointments),
                          );
                          /* showDialog(
                            context: context,
                            builder: (context) {
                              return DailyCalenderAppointments(
                                appointments: appointments, // Pass your list of appointments
                              );
                            },
                          );*/
                          //      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>DailyCalenderAppointments()));
                        }
                      },
                      style: ButtonStyle(backgroundColor:
                          WidgetStateProperty.resolveWith<Color?>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.hovered)) {
                            return primaryColor; // Color when the button is hovered
                          }
                          return primaryColor; // Default color
                        },
                      )),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.visibility,
                            size: 26,
                            color: getCardColor(context),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          Flexible(
                            child: Text("view".tr(),
                                overflow: TextOverflow.ellipsis,
                                style: appFont(context,
                                    fontSize: 16,
                                    color: getCardColor(context))),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
          Spacer(),
          SizedBox(
            width: 116,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).push(CupertinoPageRoute(
                      builder: (context) => NewAppointmentScreen(
                            selectedDate: selectedDate,
                          )));
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text("add".tr(),
                          overflow: TextOverflow.ellipsis,
                          style: appFont(context,
                              fontSize: 16, color: getCardColor(context))),
                    ),
                    SizedBox(
                      width: 3,
                    ),
                    Icon(Icons.add, size: 26, color: getCardColor(context))
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      endDrawer: SafeArea(
        child: Builder(builder: (context) {
          return Drawer(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: CustomSingleChildScrollView(
                chunkSize: 20,
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  GestureDetector(
                    onTap: () {
                      Scaffold.of(context).closeEndDrawer();
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.close,
                        size: 35,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 0,
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 10),
                      child: Text(
                        'calenderView'.tr(),
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    textDirection: leftToRightDirection,
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (mounted)
                            setState(() {
                              _currentIndex = 1;
                            });
                          Scaffold.of(context).closeEndDrawer();
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _currentIndex == 1
                                      ? getTextColor(context)
                                      : null,
                                  border: _currentIndex == 1
                                      ? null
                                      : Border.fromBorderSide(BorderSide())),
                              child: Center(
                                child: Icon(Icons.view_day,
                                    color: _currentIndex == 1
                                        ? getCardColor(context)
                                        : getIconColor(context)),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Text("day".tr(), style: appFont(context))
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Scaffold.of(context).closeEndDrawer();
                          if (mounted)
                            setState(() {
                              _currentIndex = 2;
                            });
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _currentIndex == 2
                                      ? getTextColor(context)
                                      : null,
                                  border: _currentIndex == 2
                                      ? null
                                      : Border.fromBorderSide(BorderSide())),
                              child: Center(
                                child: Icon(Icons.calendar_view_week,
                                    color: _currentIndex == 2
                                        ? getCardColor(context)
                                        : getIconColor(context)),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Text("week".tr(), style: appFont(context))
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (mounted)
                            setState(() {
                              _currentIndex = 3;
                            });
                          Scaffold.of(context).closeEndDrawer();
                        },
                        child: Column(
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _currentIndex == 3
                                      ? getTextColor(context)
                                      : null,
                                  border: _currentIndex == 3
                                      ? null
                                      : Border.fromBorderSide(BorderSide())),
                              child: Center(
                                child: Icon(Icons.calendar_view_month,
                                    color: _currentIndex == 3
                                        ? getCardColor(context)
                                        : getIconColor(context)),
                              ),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            Text(
                              "month".tr(),
                              style: appFont(context),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 0, vertical: 10),
                      child: Text(
                        'teamMembers'.tr(),
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  GestureDetector(
                    onTap: () async {
                      selectedStaff = [];
                      if (mounted) setState(() {});

                      Scaffold.of(context).closeEndDrawer();
                      sortAppointmentsWithStaff();
                    },
                    child: Container(
                      color: Colors.transparent,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              CircularAvatar(
                                radius: 30,
                                // url: e.profileImage,
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      "all".tr(),
                                      style: appFont(context,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: getTextColor(context)),
                                      textAlign: TextAlign.start,
                                    ),
                                    /*  Text(
                                      e.email ?? "",
                                      style: appFont(context,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color:
                                          getTextColor(context).withOpacity(0.7)),
                                      textAlign: TextAlign.start,
                                    ),
                                    Text(
                                      e.phoneNumber ?? "",
                                      style: appFont(context,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color:
                                          getTextColor(context).withOpacity(0.7)),
                                      textAlign: TextAlign.start,
                                    ),*/
                                  ],
                                ),
                              ),
                              if (selectedStaff.isEmpty)
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Container(
                                    child: Image.asset(
                                      "assets/images/icons/status/approved.png",
                                      height: 18,
                                      width: 22,
                                      color: getIconColor(context),
                                    ),
                                  ),
                                ),
                              /*  Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Container(
                                        child: Image.asset(
                                          "assets/images/icons/status/approved.png",
                                          height: 18,
                                          width: 22,
                                          color: black,
                                        ),
                                      ),
                                    ),*/
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Divider(color: getDividerColor(context)),
                        ],
                      ),
                    ),
                  ),
                  ...staffs.map((e) {
                    return GestureDetector(
                      onTap: () async {
                        if (selectedStaff.contains(e)) {
                          selectedStaff.remove(e);
                        } else {
                          selectedStaff.add(e);
                        }
                        if (mounted) setState(() {});

                        Scaffold.of(context).closeEndDrawer();
                        sortAppointmentsWithStaff();
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                CircularAvatar(
                                  radius: 30,
                                  url: e.profileImage,
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        e.name ?? "",
                                        style: appFont(context,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                      Text(
                                        e.email ?? "",
                                        style: appFont(context,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                getSecondaryTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                      Text(
                                        e.phoneNumber ?? "",
                                        style: appFont(context,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                                getSecondaryTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ],
                                  ),
                                ),
                                if (selectedStaff.contains(e))
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Container(
                                      child: Image.asset(
                                        "assets/images/icons/status/approved.png",
                                        height: 18,
                                        width: 22,
                                        color: getIconColor(context),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Divider(color: getDividerColor(context)),
                          ],
                        ),
                      ),
                    );
                  }),
                  /*  Row(
                    children: [
                      SizedBox(
                        width: 20,
                      ),
                      CircularAvatar(radius: 25),
                      SizedBox(
                        width: 20,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 10.0),
                        child: Text(
                          'Wendy Smith (Demo)',
                          style: appFont(context,
                              textStyle: TextStyle(
                                  color: getTextColor(context),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16)),
                        ),
                      ),
                    ],
                  ),*/
                ],
              ),
            ),
          );
        }),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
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
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        child: Text(
                          'calender'.tr(),
                          style: appFont(context,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: getTextColor(context)),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {
                          //  Navigator.of(context).pop();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(),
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
                    Align(
                      alignment: AlignmentDirectional(1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {
                          scaffoldKey.currentState!.openEndDrawer();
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
                    ),
                  ],
                ),
                Divider(color: getDividerColor(context)),
                SizedBox(
                  height: 0,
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
                                if (mounted)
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
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Text(
                                  "day".tr(),
                                  textAlign: TextAlign.center,
                                  style: appFont(context,
                                      color: _currentIndex == 1
                                          ? getCardColor(context)
                                          : getTextColor(context),
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                if (mounted)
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
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Text(
                                  "week".tr(),
                                  textAlign: TextAlign.center,
                                  style: appFont(context,
                                      color: _currentIndex == 2
                                          ? getCardColor(context)
                                          : getTextColor(context),
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                if (mounted)
                                  setState(() {
                                    _currentIndex = 3;
                                  });
                              },
                              child: Container(
                                width: w / 2,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 3
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(20),
                                    ),
                                    border: Border.all(
                                        color: _currentIndex == 3
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                child: Text(
                                  "month".tr(),
                                  textAlign: TextAlign.center,
                                  style: appFont(context,
                                      color: _currentIndex == 3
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
                    SizedBox(
                      height: 5,
                    ),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Expanded(
                        child: _currentIndex == 1
                            ? Theme(
                                data: Theme.of(context).copyWith(
                                  scaffoldBackgroundColor:
                                      getBackgroundColor(context),
                                  canvasColor: getBackgroundColor(context),
                                  cardColor: getCardColor(context),
                                  dividerColor: getDividerColor(context),
                                  textTheme:
                                      Theme.of(context).textTheme.copyWith(
                                            bodyMedium: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: getTextColor(context),
                                                ),
                                            bodySmall: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: getSecondaryTextColor(
                                                      context),
                                                ),
                                            bodyLarge: Theme.of(context)
                                                .textTheme
                                                .bodyLarge
                                                ?.copyWith(
                                                  color: getTextColor(context),
                                                ),
                                            labelMedium: Theme.of(context)
                                                .textTheme
                                                .labelMedium
                                                ?.copyWith(
                                                  color: getTextColor(context),
                                                ),
                                            labelSmall: Theme.of(context)
                                                .textTheme
                                                .labelSmall
                                                ?.copyWith(
                                                  color: getSecondaryTextColor(
                                                      context),
                                                ),
                                          ),
                                  colorScheme: Theme.of(context)
                                      .colorScheme
                                      .copyWith(
                                        surface: getBackgroundColor(context),
                                        background: getBackgroundColor(context),
                                        onSurface: getTextColor(context),
                                      ),
                                ),
                                child: DayView<AppointmentModel>(
                                  key: state,
                                  onPageChange: (sa, gg) {
                                    selectedDate = sa;
                                    loadAppointmentsForDate(sa);
                                    if (mounted) setState(() {});
                                  },

                                  controller: _dayEventController,

                                  eventArranger: MergeEventArranger(),
                                  eventTileBuilder: (date,
                                      List<CalendarEventData<AppointmentModel>>
                                          events,
                                      boundary,
                                      start,
                                      end) {
                                    print(events.length);
                                    print("events.length");

                                    return SizedBox(
                                      height: 200,
                                      child: Row(children: [
                                        if (events.isNotEmpty)
                                          Expanded(
                                            child: Builder(builder: (context) {
                                              AppointmentModel appointment =
                                                  events.first.event!;
                                              AppointmentStatus? status =
                                                  appointmentStatusList
                                                      .where((element) =>
                                                          element.label
                                                              .toLowerCase() ==
                                                          appointment.status)
                                                      .firstOrNull;
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context).push(
                                                      CupertinoPageRoute(
                                                          builder: (context) =>
                                                              ViewAppointment(
                                                                appointment:
                                                                    appointment,
                                                              )));
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: status?.label ==
                                                            'Approved'
                                                        ? Colors.green
                                                        : status?.label ==
                                                                "Pending"
                                                            ? Colors.orange
                                                            : status?.label ==
                                                                    "Canceled"
                                                                ? Colors.red
                                                                : status?.label ==
                                                                        "Rejected"
                                                                    ? Colors.red
                                                                    : Colors
                                                                        .blue,
                                                  ),
                                                  margin:
                                                      EdgeInsets.only(right: 1),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5),
                                                  child: Center(
                                                      child: Text(
                                                    appointment.id.toString(),
                                                    style: appFont(context,
                                                        color: selectedDate ==
                                                                date
                                                            ? getCardColor(
                                                                context)
                                                            : getSecondaryTextColor(
                                                                context)),
                                                  )),
                                                ),
                                              );
                                            }),
                                          ),
                                        if (events.length > 1)
                                          Expanded(
                                            child: Builder(builder: (context) {
                                              AppointmentModel appointment =
                                                  events[1].event!;
                                              AppointmentStatus? status =
                                                  appointmentStatusList
                                                      .where((element) =>
                                                          element.label
                                                              .toLowerCase() ==
                                                          appointment.status)
                                                      .firstOrNull;
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context).push(
                                                      CupertinoPageRoute(
                                                          builder: (context) =>
                                                              ViewAppointment(
                                                                appointment:
                                                                    appointment,
                                                              )));
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: status?.label ==
                                                            'Approved'
                                                        ? Colors.green
                                                        : status?.label ==
                                                                "Pending"
                                                            ? Colors.orange
                                                            : status?.label ==
                                                                    "Canceled"
                                                                ? Colors.red
                                                                : status?.label ==
                                                                        "Rejected"
                                                                    ? Colors.red
                                                                    : Colors
                                                                        .blue,
                                                  ),
                                                  margin:
                                                      EdgeInsets.only(right: 1),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5),
                                                  child: Center(
                                                      child: Text(
                                                    appointment.id.toString(),
                                                    style: appFont(context,
                                                        color: selectedDate ==
                                                                date
                                                            ? getCardColor(
                                                                context)
                                                            : getSecondaryTextColor(
                                                                context)),
                                                  )),
                                                ),
                                              );
                                            }),
                                          ),
                                        if (events.length > 2)
                                          Expanded(
                                            child: Builder(builder: (context) {
                                              AppointmentModel appointment =
                                                  events[2].event!;
                                              AppointmentStatus? status =
                                                  appointmentStatusList
                                                      .where((element) =>
                                                          element.label
                                                              .toLowerCase() ==
                                                          appointment.status)
                                                      .firstOrNull;
                                              return GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context).push(
                                                      CupertinoPageRoute(
                                                          builder: (context) =>
                                                              ViewAppointment(
                                                                appointment:
                                                                    appointment,
                                                              )));
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: status?.label ==
                                                            'Approved'
                                                        ? Colors.green
                                                        : status?.label ==
                                                                "Pending"
                                                            ? Colors.orange
                                                            : status?.label ==
                                                                    "Canceled"
                                                                ? Colors.red
                                                                : status?.label ==
                                                                        "Rejected"
                                                                    ? Colors.red
                                                                    : Colors
                                                                        .blue,
                                                  ),
                                                  margin:
                                                      EdgeInsets.only(right: 1),
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 5),
                                                  child: Center(
                                                      child: Text(
                                                    appointment.id.toString(),
                                                    style: appFont(context,
                                                        color: selectedDate ==
                                                                date
                                                            ? getCardColor(
                                                                context)
                                                            : getSecondaryTextColor(
                                                                context)),
                                                  )),
                                                ),
                                              );
                                            }),
                                          ),
                                        if (events.length > 3)
                                          if (events.length < 5)
                                            Expanded(
                                              child:
                                                  Builder(builder: (context) {
                                                AppointmentModel appointment =
                                                    events[3].event!;
                                                AppointmentStatus? status =
                                                    appointmentStatusList
                                                        .where((element) =>
                                                            element.label
                                                                .toLowerCase() ==
                                                            appointment.status)
                                                        .firstOrNull;
                                                return GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).push(
                                                        CupertinoPageRoute(
                                                            builder: (context) =>
                                                                ViewAppointment(
                                                                  appointment:
                                                                      appointment,
                                                                )));
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      color: status?.label ==
                                                              'Approved'
                                                          ? Colors.green
                                                          : status?.label ==
                                                                  "Pending"
                                                              ? Colors.orange
                                                              : status?.label ==
                                                                      "Canceled"
                                                                  ? Colors.red
                                                                  : status?.label ==
                                                                          "Rejected"
                                                                      ? Colors
                                                                          .red
                                                                      : Colors
                                                                          .blue,
                                                    ),
                                                    margin: EdgeInsets.only(
                                                        right: 1),
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 5),
                                                    child: Center(
                                                        child: Text(
                                                      appointment.id.toString(),
                                                      style: appFont(context,
                                                          color: selectedDate ==
                                                                  date
                                                              ? getCardColor(
                                                                  context)
                                                              : getSecondaryTextColor(
                                                                  context)),
                                                    )),
                                                  ),
                                                );
                                              }),
                                            ),
                                        if (events.length > 4)
                                          Expanded(
                                            child: SizedBox(
                                              height: 40,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 1.0),
                                                child: TextButton(
                                                  onPressed: () {
                                                    if (events.isEmpty) {
                                                      showToast(context,
                                                          "No Appointments Found");
                                                    } else {
                                                      showModalBottomSheet(
                                                        context: context,
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        builder: (_) =>
                                                            DailyCalendarBottomSheet(
                                                                appointments: events
                                                                    .map((e) =>
                                                                        e.event!)
                                                                    .toList()),
                                                      );
                                                      /* showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          DailyCalenderAppointments(
                                                              appointments:
                                                                  events.map((e) =>e.event!).toList()));*/
                                                      //      Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>DailyCalenderAppointments()));
                                                    }
                                                  },
                                                  style: ButtonStyle(
                                                      backgroundColor:
                                                          WidgetStateProperty
                                                              .resolveWith<
                                                                  Color?>(
                                                    (Set<WidgetState> states) {
                                                      if (states.contains(
                                                          WidgetState
                                                              .hovered)) {
                                                        return primaryColor; // Color when the button is hovered
                                                      }
                                                      return primaryColor; // Default color
                                                    },
                                                  )),
                                                  child: Text("viewAll".tr(),
                                                      style: appFont(context,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: getCardColor(
                                                              context))),
                                                ),
                                              ),
                                            ),
                                          ),
                                      ]),
                                    );
                                  },
                                  fullDayEventBuilder: (events, date) {
                                    // Return your widget to display full day event view.

                                    return Container();
                                  },
                                  headerStyle: HeaderStyle(
                                      /*decoration:
                                      BoxDecoration(color: getCardColor(context)),*/
                                      headerTextStyle: appFont(context,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          color: getTextColor(context))),
                                  showVerticalLine: true,
                                  safeAreaOption: SafeAreaOption(top: false),
                                  // To display live time line in day view.
                                  showLiveTimeLineInAllDays: true,
                                  // To display live time line in all pages in day view.
                                  minDay: DateTime(1990),
                                  maxDay: DateTime(2050),
                                  initialDay: selectedDate ?? DateTime(2023),
                                  heightPerMinute: 1.5,
                                  dateStringBuilder: (DateTime dd,
                                      {DateTime? secondaryDate}) {
                                    return DateFormat("EEEE dd MMM, yyyy", 'en')
                                        .format(dd);
                                  },
                                  // height occupied by 1 minute time span.
                                  // To define how simultaneous events will be arranged.
                                  onEventTap: (events, date) => print(events),
                                  onDateLongPress: (date) => print(date),
                                ))
                            : _currentIndex == 2
                                ? Theme(
                                    data: Theme.of(context).copyWith(
                                      scaffoldBackgroundColor:
                                          getBackgroundColor(context),
                                      canvasColor: getBackgroundColor(context),
                                      cardColor: getCardColor(context),
                                      dividerColor: getDividerColor(context),
                                      textTheme: Theme.of(context)
                                          .textTheme
                                          .copyWith(
                                            bodyMedium: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: getTextColor(context),
                                                ),
                                            bodySmall: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: getSecondaryTextColor(
                                                      context),
                                                ),
                                          ),
                                      colorScheme: Theme.of(context)
                                          .colorScheme
                                          .copyWith(
                                            surface:
                                                getBackgroundColor(context),
                                            background:
                                                getBackgroundColor(context),
                                            onSurface: getTextColor(context),
                                          ),
                                    ),
                                    child: WeekView<List<AppointmentModel>>(
                                      controller: _eventController,
                                      headerStringBuilder: getWeekHeader,
                                      onDateTap: (dd) {
                                        selectedDate = dd;
                                        if (mounted) setState(() {});
                                        state.currentState!.animateToDate(dd);
                                      },
                                      headerStyle: HeaderStyle(
                                          headerTextStyle: appFont(context,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: getTextColor(context))),

                                      onPageChange: (date, direction) {
                                        loadAppointmentsForWeek(
                                            date); // Load appointments when sliding
                                      },
                                      eventTileBuilder: (date,
                                          List<
                                                  CalendarEventData<
                                                      List<AppointmentModel>?>>
                                              events,
                                          boundary,
                                          start,
                                          end) {
                                        print(events.length);
                                        List<AppointmentModel> appointments =
                                            events.map((e) => e.event).last ??
                                                [];
                                        return GestureDetector(
                                          onTap: () {
                                            //  if (selectedDate == date) {
                                            //   selectedDate = null;
                                            //  } else {
                                            selectedDate = date;
                                            //  }
                                            loadAppointmentsForDate(date);
                                            if (mounted) setState(() {});
                                          },
                                          child: Container(
                                            height: 60,
                                            width: 60,
                                            decoration: BoxDecoration(
                                                color: selectedDate == date
                                                    ? primaryColor
                                                    : null),
                                            child: Align(
                                                alignment: Alignment.topCenter,
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      date.day.toString(),
                                                      style: appFont(context,
                                                          color: selectedDate ==
                                                                  date
                                                              ? getCardColor(
                                                                  context)
                                                              : getSecondaryTextColor(
                                                                  context)),
                                                    ),
                                                    //  if (appointments.length>0)
                                                    Container(
                                                      decoration: BoxDecoration(
                                                          color: Theme.of(context)
                                                                      .brightness ==
                                                                  Brightness
                                                                      .dark
                                                              ? Colors.white
                                                                  .withOpacity(
                                                                      0.2)
                                                              : Colors.black,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topLeft:
                                                                Radius.circular(
                                                                    15),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                    15),
                                                            bottomRight:
                                                                Radius.circular(
                                                                    15),
                                                          )),
                                                      child: Center(
                                                        child: Text(
                                                          '+${appointments.length}',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: appFont(
                                                              context,
                                                              color:
                                                                  getCardColor(
                                                                      context),
                                                              fontSize: 14,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),
                                                    )
                                                  ],
                                                )),
                                          ),
                                        );
                                      },

                                      fullDayEventBuilder: (events, date) {
                                        // Return your widget to display full day event view.
                                        return Container();
                                      },
                                      showLiveTimeLineInAllDays: false,
                                      // To display live time line in all pages in week view.
                                      // width: 400, // width of week view.
                                      minDay: DateTime(1990),
                                      maxDay: DateTime(2050),
                                      initialDay:
                                          selectedDate ?? DateTime.now(),
                                      heightPerMinute: 1,
                                      // height occupied by 1 minute time span.
                                      eventArranger: SideEventArranger(),
                                      // To define how simultaneous events will be arranged.
                                      onEventTap: (events, date) =>
                                          print(events),
                                      safeAreaOption:
                                          SafeAreaOption(top: false),
                                      onDateLongPress: (date) => print(date),
                                      /*   weekPageHeaderBuilder: (dd, da) {
                                      return Container();
                                    },*/
                                      weekTitleHeight: 75,

                                      weekDayBuilder: (e) {
                                        return GestureDetector(
                                          onTap: () {
                                            selectedDate = e;
                                            if (mounted) setState(() {});
                                            state.currentState!
                                                .animateToDate(e);
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              children: [
                                                Container(
                                                    height: 35,
                                                    width: 35,
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: selectedDate
                                                                  ?.day ==
                                                              e.day
                                                          ? primaryColor
                                                          : Colors.transparent,
                                                    ),
                                                    child: Center(
                                                        child: Text(
                                                      e.day.toString(),
                                                      style: appFont(context,
                                                          color: selectedDate
                                                                      ?.day ==
                                                                  e.day
                                                              ? getCardColor(
                                                                  context)
                                                              : getTextColor(
                                                                  context),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 18),
                                                    ))),
                                                Text(
                                                  DateFormat.E('en').format(e),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: appFont(context,
                                                      color:
                                                          selectedDate?.day ==
                                                                  e.day
                                                              ? primaryColor
                                                              : getTextColor(
                                                                  context),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      },
                                      startDay: WeekDays
                                          .sunday, // To change the first day of the week.
                                    ))
                                : Theme(
                                    data: Theme.of(context).copyWith(
                                      scaffoldBackgroundColor:
                                          getBackgroundColor(context),
                                      canvasColor: getBackgroundColor(context),
                                      cardColor: getCardColor(context),
                                      dividerColor: getDividerColor(context),
                                      textTheme: Theme.of(context)
                                          .textTheme
                                          .copyWith(
                                            bodyMedium: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                  color: getTextColor(context),
                                                ),
                                            bodySmall: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: getSecondaryTextColor(
                                                      context),
                                                ),
                                          ),
                                      colorScheme: Theme.of(context)
                                          .colorScheme
                                          .copyWith(
                                            surface:
                                                getBackgroundColor(context),
                                            background:
                                                getBackgroundColor(context),
                                            onSurface: getTextColor(context),
                                          ),
                                    ),
                                    child: MonthView(
                                      controller: EventController(),

                                      // to provide custom UI for month cells.
                                      cellBuilder: (date, events, isToday,
                                          isInMonth, aikor) {
                                        // Return your widget to display as month cell.

                                        if (!isInMonth) {
                                          return SizedBox.shrink();
                                        }

                                        List<AppointmentModel> appointments =
                                            apiAppointments
                                                    ?.where(
                                                      (element) =>
                                                          formatSecondsToDateTime(
                                                                  /*int.tryParse(*/
                                                                  element.startsAt /*??"0")*/ ??
                                                                      0)
                                                              .getDayDifference(
                                                                  date) <
                                                          1,
                                                    )
                                                    .toList() ??
                                                [];

                                        return GestureDetector(
                                          onTap: () {
                                            if (selectedDate == date) {
                                              selectedDate = null;
                                            } else {
                                              selectedDate = date;
                                            }
                                            loadAppointmentsForDate(date);
                                            loadAppointmentsForWeek(date);
                                            if (mounted) setState(() {});
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: selectedDate == date
                                                    ? primaryColor
                                                    : isToday
                                                        ? getDividerColor(
                                                            context)
                                                        : null),
                                            child: Align(
                                                alignment: Alignment.topCenter,
                                                child: Column(
                                                  children: [
                                                    Text(
                                                      date.day.toString(),
                                                      style: appFont(context,
                                                          color: selectedDate ==
                                                                  date
                                                              ? getCardColor(
                                                                  context)
                                                              : getSecondaryTextColor(
                                                                  context)),
                                                    ),
                                                    if (appointments.isNotEmpty)
                                                      Container(
                                                        height: 25,
                                                        width: 30,
                                                        decoration:
                                                            BoxDecoration(
                                                                color: Theme.of(context)
                                                                            .brightness ==
                                                                        Brightness
                                                                            .dark
                                                                    ? Colors
                                                                        .white
                                                                        .withOpacity(
                                                                            0.2)
                                                                    : Colors
                                                                        .black,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          15),
                                                                  bottomLeft: Radius
                                                                      .circular(
                                                                          15),
                                                                  bottomRight: Radius
                                                                      .circular(
                                                                          15),
                                                                )),
                                                        child: Center(
                                                          child: Text(
                                                            '+${appointments.length}',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: appFont(
                                                                context,
                                                                color:
                                                                    getCardColor(
                                                                        context),
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold),
                                                          ),
                                                        ),
                                                      )
                                                  ],
                                                )),
                                          ),
                                        );
                                      },
                                      minMonth: DateTime(1990),
                                      maxMonth: DateTime(2050),
                                      safeAreaOption:
                                          SafeAreaOption(top: false),
                                      initialMonth:
                                          selectedDate ?? DateTime.now(),
                                      useAvailableVerticalSpace: true,
                                      cellAspectRatio: 0.8,
                                      headerStyle: HeaderStyle(
                                          headerTextStyle: appFont(context,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: getTextColor(context))),
                                      headerStringBuilder: (DateTime dd,
                                          {DateTime? secondaryDate}) {
                                        return DateFormat("MMMM, yyyy", 'en')
                                            .format(dd);
                                      },
                                      onPageChange: (date, pageIndex) =>
                                          print("$date, $pageIndex"),
                                      onCellTap: (events, date) {
                                        // Implement callback when user taps on a cell.
                                        print(events);
                                      },
                                      startDay: WeekDays.sunday,
                                      // To change the first day of the week.
                                      // This callback will only work if cellBuilder is null.
                                      onEventTap: (event, date) => print(event),
                                      onDateLongPress: (date) => print(date),
                                    )),
                      ),
                    ),
                  ],
                )),
                SizedBox(
                  height: 60,
                ),
              ],
            ),
          ),
          Container(
              color: getCardColor(context),
              child: Divider(
                height: 2,
                color: getDividerColor(context),
              )),
        ],
      ),
    );
  }

  void showDownloadSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'exportToCsv'.tr(),
                style: appFont(context,
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'importCsv'.tr(),
                style: appFont(context,
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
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
              'close'.tr(),
              style: appFont(context,
                  color: getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

  String getWeekHeader(DateTime date, {DateTime? secondaryDate}) {
    return "${DateFormat('MMM dd,yyyy', 'en').format(date)} to ${DateFormat('MMM dd,yyyy', 'en').format(secondaryDate!)}";
  }
}
