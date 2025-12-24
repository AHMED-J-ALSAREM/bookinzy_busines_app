import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';

class DailyCalendarBottomSheet extends StatelessWidget {
  final List<AppointmentModel> appointments;

  const DailyCalendarBottomSheet({super.key, required this.appointments});

  @override
  Widget build(BuildContext context) {
    final appointmentProvider = Provider.of<AppointmentProvider>(context);

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.4,
      maxChildSize: appointments.length < 2
          ? 0.4
          : appointments.length < 4
              ? 0.7
              : 0.9,
      minChildSize: 0.4,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: getCardColor(context),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              SizedBox(height: 10),
              Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: getDividerColor(context),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Row(
                  children: [
                    Text(
                      appointments.isNotEmpty
                          ? DateFormat("MMMM dd, yyyy").format(
                              formatSecondsToDateTime(
                                  appointments.first.startsAt ?? 0))
                          : "",
                      style: appFont(
                        context,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: getTextColor(context),
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.close, color: getIconColor(context)),
                      onPressed: () => Navigator.of(context).pop(),
                    )
                  ],
                ),
              ),
              Divider(height: 0, color: getDividerColor(context)),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.all(12),
                  itemCount: appointments.length,
                  itemBuilder: (context, index) {
                    final appointment = appointments[index];
                    final status = appointmentStatusList
                        .where(
                            (s) => s.label.toLowerCase() == appointment.status)
                        .firstOrNull;

                    final staff = appointmentProvider.staffs
                        .where((s) => s.id == appointment.staffId)
                        .firstOrNull;

                    final customer = appointmentProvider.customers
                        .where((c) => c.id == appointment.customerId)
                        .firstOrNull;

                    final bgColor = switch (status?.label) {
                      'Approved' => Colors.green.shade600,
                      'Pending' => Colors.orange.shade600,
                      'Canceled' || 'Rejected' => Colors.red.shade600,
                      _ => Colors.blue.shade600,
                    };

                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          CupertinoPageRoute(
                            builder: (_) =>
                                ViewAppointment(appointment: appointment),
                          ),
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: bgColor.withOpacity(0.2),
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "ID: ${appointment.id}",
                              style: appFont(
                                context,
                                color: getCardColor(context),
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "${formatSecondsToTimeString(appointment.startsAt ?? 0)} - ${formatSecondsToTimeString(appointment.endsAt ?? 0)}",
                              style: appFont(
                                context,
                                color: getCardColor(context).withOpacity(0.9),
                                fontSize: 16,
                              ),
                            ),
                            if (staff != null) ...[
                              SizedBox(height: 4),
                              Text(
                                staff.name ?? "",
                                style: appFont(
                                  context,
                                  color: getCardColor(context),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                            SizedBox(height: 8),
                            Row(
                              children: [
                                if (customer?.profileImage != null)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: CircularAvatar(
                                      radius: 14,
                                      url: customer?.profileImage,
                                    ),
                                  ),
                                Expanded(
                                  child: Text(
                                    customer?.firstName ?? '',
                                    style: appFont(
                                      context,
                                      color: getCardColor(context),
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      status?.label ?? 'Waiting',
                                      style: appFont(
                                        context,
                                        color: getCardColor(context),
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Image.asset(
                                      status?.iconPath ??
                                          "assets/images/icons/status/waiting.png",
                                      width: 22,
                                      height: 22,
                                      color: getCardColor(context),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
