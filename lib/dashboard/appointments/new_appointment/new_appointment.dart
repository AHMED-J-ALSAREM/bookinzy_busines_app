import 'package:bookinzy/api/appointments/add_appointment_api.dart';
import 'package:bookinzy/api/appointments/update_appointment_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/appointment_coupons_tab.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/appointment_custom_tab.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/appointment_details.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/appointment_extras_tab.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bookinzy/widgets/default_exit_sheet.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';

class NewAppointmentScreen extends StatefulWidget {
  AppointmentModel? appointmentModel;
  DateTime? selectedDate;

  NewAppointmentScreen({super.key, this.appointmentModel, this.selectedDate});

  @override
  _NewAppointmentScreenState createState() => _NewAppointmentScreenState();
}

class _NewAppointmentScreenState extends State<NewAppointmentScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  int _currentIndex = 0;
  bool checkboxValue = false;

  @override
  void initState() {
    super.initState();
    // Fetch data when the screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppointmentProvider>(context, listen: false)
          .initializeData(widget.appointmentModel)
          .then((value) {
        if (widget.selectedDate != null) {
          final appointmentProvider =
              Provider.of<AppointmentProvider>(context, listen: false);
          appointmentProvider.selectDate(widget.selectedDate!);
        }
      });
    });
  }

  Future<dynamic> pushWidget(Widget eis) {
    return Navigator.of(context)
        .push(CupertinoPageRoute(builder: (context) => eis));
  }

  @override
  Widget build(BuildContext context) {
    final appointmentProvider =
        Provider.of<AppointmentProvider>(context, listen: false);

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      widget.appointmentModel != null
                          ? "Edit Appointment"
                          : 'New Appointment',
                      style: appFont(
                        context,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: getTextColor(context),
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return const DefaultExitSheet();
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(Icons.close,
                        color: getIconColor(context), size: 28),
                  ),
                ),
              ],
            ),
            const Divider(),
            if (widget.appointmentModel != null)
              Align(
                alignment: AlignmentDirectional(-1.00, 0.00),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15, top: 0),
                  child: Text(
                    "#${widget.appointmentModel!.id?.toString() ?? ""}",
                    style: appFont(
                      context,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Column(
                children: [
                  // Tabs
                  _buildTabs(),

                  const Divider(),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Builder(builder: (context) {
                        return _buildTabContent(_currentIndex);
                      }),
                    ),
                  ),
                ],
              ),
            ),
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTabs() {
    final tabs = [
      "appointmentDetails".tr(),
      "extras".tr(),
      "customFields".tr(),
      "coupons".tr(),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(
            tabs.length,
            (index) => GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = index;
                });
              },
              child: Container(
                width: 130,
                height: 40,
                margin: EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: _currentIndex == index
                      ? black // Replace `primaryColor`
                      : Colors.transparent,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  border: Border.all(
                    color: _currentIndex == index
                        ? getTextColor(context)
                        : getDividerColor(context),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                child: Center(
                  child: Text(
                    tabs[index],
                    textAlign: TextAlign.center,
                    style: appFont(
                      context,
                      color: _currentIndex == index
                          ? getCardColor(context)
                          : getTextColor(context),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(int index) {
    final tabWidgets = [
      AppointmentDetailTab(pushWidget),
      AppointmentExtrasTab(),
      AppointmentCustomTab(),
      AppointmentCouponsTab(),
    ];

    return tabWidgets[index];
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return const DefaultExitSheet();
                  },
                );
              },
              style: TextButton.styleFrom(
                elevation: 5,
              ),
              child: Text('cancel'.tr(),
                  style: appFont(context, fontSize: 18, color: getCardColor(context))),
            ),
          ),
          SizedBox(
            width: 10,
          ),
          if (widget.appointmentModel != null)
            Expanded(
              child: TextButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return SwipeableButtonSheet();
                    },
                  );
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                  backgroundColor: Colors.red,
                ),
                child: Text('delete'.tr(),
                    style: appFont(context, fontSize: 18, color: getCardColor(context))),
              ),
            ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                if (widget.appointmentModel != null) {
                  updateAppointment();
                } else {
                  createAppointment();
                }
              },
              style: TextButton.styleFrom(
                elevation: 5,
                backgroundColor: primaryColor, // Replace `primaryColor`
              ),
              child: Text('save'.tr(),
                  style: appFont(context, fontSize: 18, color: getCardColor(context))),
            ),
          ),
        ],
      ),
    );
  }

  // Function to create an appointment
  Future<void> createAppointment() async {
    AppointmentProvider p =
        Provider.of<AppointmentProvider>(context, listen: false);

    if (p.selectedLocation == null) {
      showToast(context, "pleaseSelectLocation".tr());
      return;
    }
    if (p.selectedCustomer == null) {
      showToast(context, "pleaseSelectCustomer".tr());
      return;
    }
    if (p.selectedCategory == null) {
      showToast(context, "pleaseSelectCategory".tr());
      return;
    }
    if (p.selectedService == null) {
      showToast(context, "pleaseSelectService".tr());
      return;
    }
    if (p.selectedStaff == null) {
      showToast(context, "pleaseSelectStaff".tr());
      return;
    }
    if (p.selectedDate == null) {
      showToast(context, "pleaseSelectDate".tr());
      return;
    }
    if (p.selectedTime == null) {
      showToast(context, "pleaseSelectTime".tr());
      return;
    }

    // All checks passed, call the API to create the appointment
    try {
      AppointmentData data = generateAppointmentData(
          selectedDate: p.selectedDate!,
          selectedTime: p.selectedTime!,
          serviceDuration: p.selectedService!.duration ?? 10,
          bufferBefore: p.selectedService!.bufferBefore ?? 0,
          bufferAfter: p.selectedService!.bufferAfter ?? 0);

      AppointmentModel newAppointment = AppointmentModel(
          locationId: p.selectedLocation!.id,
          customerId: p.selectedCustomer!.id,
          serviceId: p.selectedService!.id,
          staffId: p.selectedStaff!.id,
          startsAt: data.startsAt,
          endsAt: data.endsAt,
          busyFrom: data.busyFrom,
          busyTo: data.busyTo,
          createdAt: data.createdAt.toString(),
          tenantId: p.selectedService!.tenantId,
          status: p.selectedStatus.toLowerCase(),
          note: p.notesController.text,
          paymentId: p.paymentId,
          weight: p.weight,
          paymentMethod: p.paymentMethod,
          paymentStatus: p.paymentStatus,
          paidAmount: p.paidAmount ?? p.selectedService!.price ?? '0',
          recurringId: p.recurringId,
          locale: p.locale,
          clientTimezone: p.clientTimezone);

      print(newAppointment.toJson());

      bool? success = await addAppointmentApi(newAppointment.toJson());

      if (success ?? false) {
        showToast(context, "appointmentCreatedSuccess".tr());
        Navigator.of(context).pop(true);
      } else {
        showToast(context, "serverError".tr());
      }
    } catch (e) {
      showToast(context, "serverError".tr());
    }
  }

  // Function to create an appointment
  Future<void> updateAppointment() async {
    AppointmentProvider p =
        Provider.of<AppointmentProvider>(context, listen: false);

    if (p.selectedLocation == null) {
      showToast(context, "pleaseSelectLocation".tr());
      return;
    }
    if (p.selectedCustomer == null) {
      showToast(context, "pleaseSelectCustomer".tr());
      return;
    }
    if (p.selectedCategory == null) {
      showToast(context, "pleaseSelectCategory".tr());
      return;
    }
    if (p.selectedService == null) {
      showToast(context, "pleaseSelectService".tr());
      return;
    }
    if (p.selectedStaff == null) {
      showToast(context, "pleaseSelectStaff".tr());
      return;
    }
    if (p.selectedDate == null) {
      showToast(context, "pleaseSelectDate".tr());
      return;
    }
    if (p.selectedTime == null) {
      showToast(context, "pleaseSelectTime".tr());
      return;
    }

    // All checks passed, call the API to create the appointment
    try {
      AppointmentData data = generateAppointmentData(
          selectedDate: p.selectedDate!,
          selectedTime: p.selectedTime!,
          serviceDuration: p.selectedService!.duration ?? 10,
          bufferBefore: p.selectedService!.bufferBefore ?? 0,
          bufferAfter: p.selectedService!.bufferAfter ?? 0);

      AppointmentModel newAppointment = AppointmentModel(
          id: widget.appointmentModel!.id!,
          locationId: p.selectedLocation!.id,
          customerId: p.selectedCustomer!.id,
          serviceId: p.selectedService!.id,
          staffId: p.selectedStaff!.id,
          startsAt: data.startsAt,
          endsAt: data.endsAt,
          busyFrom: data.busyFrom,
          busyTo: data.busyTo,
          createdAt:
              widget.appointmentModel!.createdAt ?? data.createdAt.toString(),
          tenantId: p.selectedService!.tenantId,
          status: p.selectedStatus.toLowerCase(),
          note: p.notesController.text,
          paymentId: p.paymentId,
          weight: p.weight,
          paymentMethod: p.paymentMethod,
          paymentStatus: p.paymentStatus,
          paidAmount: p.paidAmount ?? p.selectedService!.price ?? '0',
          recurringId: p.recurringId,
          locale: p.locale,
          clientTimezone: p.clientTimezone);

      print(newAppointment.toJson());

      bool? success = await updateAppointmentApi(
          newAppointment.toJson(), widget.appointmentModel!.id!.toString());

      if (success ?? false) {
        showToast(context, "appointmentUpdatedSuccess".tr());
        Navigator.of(context).pop(true);
      } else {
        showToast(context, "serverError".tr());
      }
    } catch (e) {
      showToast(context, "serverError".tr());
    }
  }
}

AppointmentData generateAppointmentData({
  required DateTime selectedDate,
  required String selectedTime,
  required int serviceDuration,
  required int bufferBefore,
  required int bufferAfter,
}) {
  // Combine selected date and time
  DateTime startsAt = combineDateAndTime(selectedDate, selectedTime);

  // Calculate ends_at
  DateTime endsAt = addMinutes(startsAt, serviceDuration);

  // Calculate busy_from (starts_at - buffer_before)
  DateTime busyFrom = addMinutes(startsAt, -bufferBefore);

  // Calculate busy_to (ends_at + buffer_after)
  DateTime busyTo = addMinutes(endsAt, bufferAfter);

  // Get current time as created_at
  DateTime createdAt = DateTime.now();

  // Return an instance of AppointmentData
  return AppointmentData(
    startsAt: (dateTimeToMilliseconds(startsAt) / 1000).toInt(),
    endsAt: (dateTimeToMilliseconds(endsAt) / 1000).toInt(),
    busyFrom: (dateTimeToMilliseconds(busyFrom) / 1000).toInt(),
    busyTo: (dateTimeToMilliseconds(busyTo) / 1000).toInt(),
    createdAt: (dateTimeToMilliseconds(createdAt) / 1000).toInt(),
  );
}

/// Converts a `DateTime` object to milliseconds since epoch.
int dateTimeToMilliseconds(DateTime dateTime) {
  return dateTime.millisecondsSinceEpoch;
}

/// Combines a selected date and time string into a `DateTime` object.
DateTime combineDateAndTime(DateTime date, String timeString) {
  final timeParts = timeString.split(RegExp(r'[:\s]'));
  int hour = int.parse(timeParts[0]);
  int minute = int.parse(timeParts[1]);
  bool isPm = timeParts[2] == 'PM';

  if (isPm && hour != 12) {
    hour += 12; // Convert PM hour to 24-hour format
  } else if (!isPm && hour == 12) {
    hour = 0; // Handle midnight case
  }

  return DateTime(date.year, date.month, date.day, hour, minute);
}

/// Adds a duration in minutes to a `DateTime` object.
DateTime addMinutes(DateTime dateTime, int minutes) {
  return dateTime.add(Duration(minutes: minutes));
}

class AppointmentData {
  final int startsAt;
  final int endsAt;
  final int busyFrom;
  final int busyTo;
  final int createdAt;

  AppointmentData({
    required this.startsAt,
    required this.endsAt,
    required this.busyFrom,
    required this.busyTo,
    required this.createdAt,
  });

  @override
  String toString() {
    return 'AppointmentData(startsAt: $startsAt, endsAt: $endsAt, busyFrom: $busyFrom, busyTo: $busyTo, createdAt: $createdAt)';
  }
}
