import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';

Widget buildDropdown<T>(
    {required String label,
      required String hint,
      required T? value,
      required List<DropdownMenuItem<T>> items,
      required ValueChanged<T?> onChanged,
      void Function()? onTap,
      Widget? postWidget,
      Widget? prefixIcon, required List<T> list}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(fontFamily: "ReadexPro",
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textDarkBlue,
        ),
      ),
      const SizedBox(height: 10),
      Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              padding: const EdgeInsets.only(left: 10, bottom: 5),
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(6)),
                border: Border.all(color: darkGrey/*primaryColor*/, width: 0.6),
                color: Colors.white,
              ),
              child: DropdownButton<T>(
                isExpanded: true,
                underline: const SizedBox.shrink(),
                padding: const EdgeInsets.only(top: 5),
                style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue,
                ),
                hint: Text(hint),
                onTap: onTap,
                value: list.contains(value)?value:null,
                items: items,
                onChanged: onChanged,
              ),
            ),
          ),
          postWidget ?? const SizedBox.shrink()
        ],
      ),
    ],
  );
}


List<DropdownMenuItem<String>> buildStatusDropdownItems() {

  return appointmentStatusList.map((status) {
    return DropdownMenuItem<String>(
      value: status.label,
      child: Row(
        children: [
          Image.asset(
            status.iconPath,
            height: 20,
            width: 20,
          ),
          SizedBox(width: 10),
          Expanded(child: Text(status.label)),
        ],
      ),
    );
  }).toList();
}
List<String> buildStatusLabelsItems() {
  // Define a list of statuses with corresponding icon paths and labels
  final statusList = [
    AppointmentStatus("Pending", "assets/images/icons/status/pending.png"),
    AppointmentStatus("Approved", "assets/images/icons/status/approved.png"),
    AppointmentStatus("Canceled", "assets/images/icons/status/cancelled.png"),
    AppointmentStatus("Rejected", "assets/images/icons/status/rejected.png"),
    AppointmentStatus("Waiting", "assets/images/icons/status/waiting.png"),
  ];

  // Map each status to a DropdownMenuItem
  return statusList.map((status) {
    return status.label;
  }).toList();
}
List<DropdownMenuItem<String>> buildPaymentDropdownItems() {

  return appointmentPaymentStatusList.map((status) {
    return DropdownMenuItem<String>(
      value: status.label,
      child: Row(
        children: [
          Image.asset(
            status.iconPath,
            height: 20,
            width: 20,
          ),
          SizedBox(width: 10),
          Expanded(child: Text(status.label)),
        ],
      ),
    );
  }).toList();
}
List<String> buildPaymentLabelsItems() {
  // Define a list of statuses with corresponding icon paths and labels
  final statusList = [
    AppointmentStatus("Pending", "assets/images/icons/status/pending.png"),
    AppointmentStatus("Paid", "assets/images/icons/status/approved.png"),
    AppointmentStatus("Not Paid", "assets/images/icons/status/waiting.png"),
    AppointmentStatus("Canceled", "assets/images/icons/status/cancelled.png"),
  ];

  // Map each status to a DropdownMenuItem
  return statusList.map((status) {
    return status.label;
  }).toList();
}
