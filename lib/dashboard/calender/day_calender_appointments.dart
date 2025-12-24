import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class DailyCalenderAppointments extends StatefulWidget {
  final List<AppointmentModel> appointments;

  const DailyCalenderAppointments({super.key, required this.appointments});

  @override
  _DailyCalenderAppointmentsState createState() =>
      _DailyCalenderAppointmentsState();
}

class _DailyCalenderAppointmentsState extends State<DailyCalenderAppointments> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20),
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(15)), // Adjust this for the overall padding
      backgroundColor: Colors.transparent,
      child: Material(
        color: getCardColor(context),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 0.0),
          child: Column(
            mainAxisSize:
                MainAxisSize.min, // Adjust size dynamically based on content
            children: [
              Container(
                decoration: BoxDecoration(color: getDividerColor(context)),
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  children: [
                    Text(
                      widget.appointments.isNotEmpty
                          ? DateFormat("MMMM dd, yyyy", 'en').format(
                              formatSecondsToDateTime(
                                  widget.appointments.first.startsAt ?? 0))
                          : "",
                      style: appFont(context,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Icon(
                        Icons.close,
                        color: getIconColor(context),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              LayoutBuilder(builder: (context, constraints) {
                return ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height *
                        0.66, // up to 2/3 of screen
                  ),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: widget.appointments.map((e) {
                          AppointmentModel appointment = e;

                          final appointmentProvider =
                              Provider.of<AppointmentProvider>(context);
                          AppointmentStatus? status = appointmentStatusList
                              .where((element) =>
                                  element.label.toLowerCase() ==
                                  appointment.status)
                              .firstOrNull;

                          StaffModel? staff = appointmentProvider.staffs
                              .where((element) =>
                                  element.id == appointment.staffId)
                              .firstOrNull;

                          CustomerModel? customer = appointmentProvider
                              .customers
                              .where((element) =>
                                  element.id == appointment.customerId)
                              .firstOrNull;

                          return GestureDetector(
                            onTap: () async {
                              Navigator.of(context).push(
                                CupertinoPageRoute(
                                  builder: (context) => ViewAppointment(
                                    appointment: e,
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              margin: EdgeInsets.all(4),
                              padding: EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: status?.label == 'Approved'
                                    ? Colors.green
                                    : status?.label == "Pending"
                                        ? Colors.orange
                                        : status?.label == "Canceled"
                                            ? Colors.red
                                            : status?.label == "Rejected"
                                                ? Colors.red
                                                : Colors.blue,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "ID: ${appointment.id}",
                                    style: TextStyle(
                                      color: getCardColor(context),
                                      fontSize: 19,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    "${formatSecondsToTimeString(appointment.startsAt ?? 0)} - ${formatSecondsToTimeString(appointment.endsAt ?? 0)}",
                                    style: TextStyle(
                                      color: getCardColor(context),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text(
                                    staff?.name ?? "",
                                    style: TextStyle(
                                      color: getCardColor(context),
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: CircularAvatar(
                                            radius: 12,
                                            url: customer?.profileImage),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        customer?.firstName ?? "",
                                        style: TextStyle(
                                          color: getCardColor(context),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      Spacer(),
                                      Text(
                                        status?.label ?? "Waiting",
                                        style: TextStyle(
                                          color: getCardColor(context),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Image.asset(
                                        status?.iconPath ??
                                            "assets/images/icons/status/waiting.png",
                                        width: 25,
                                        height: 25,
                                        color: getCardColor(context),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 0,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                );
              }),
              SizedBox(
                height: 5,
              )
            ],
          ),
        ),
      ),
    );
  }
}
