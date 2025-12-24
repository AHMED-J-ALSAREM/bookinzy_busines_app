import 'dart:io';
import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image/image.dart' as img;
import 'package:provider/provider.dart';
import 'package:bookinzy/providers/font_provider.dart';


String baseUrl = "https://dev.idara.beta.bookinzy.com/api";
String staffImagePath = "public/uploads/booknetic/staff";
String locationImagePath = "public/uploads/booknetic/locations";

Color primaryColor = const Color(0xff6C70DC);
Color darkGrey = const Color(0xff3F4451);
Color offWhite = const Color(0xffFFFDFD);
Color orange = const Color(0xffF8AD5D);
Color black = const Color(0xff343331);
Color textDarkBlue = const Color(0xff2E3A59);
Color fullBlack = const Color(0xff000000);
Color lightPurple = const Color(0xffE2E2F7);
Color evenLightPurple = const Color(0xffF8F8FD);

// Dynamic Colors for Dark Mode Support
Color getBackgroundColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF121212)
      : evenLightPurple;
}

Color getCardColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF1E1E1E)
      : Colors.white;
}

Color getTextColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.white
      : textDarkBlue;
}

Color getSecondaryTextColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.white70
      : textDarkBlue.withOpacity(0.7);
}

Color getDividerColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.white24
      : Colors.black12;
}

Color getIconColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.white
      : textDarkBlue;
}

Color getContainerColor(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? const Color(0xFF2A2A2A)
      : Colors.white;
}

List<String> times = generateTimeSlots();


List<String> generateTimeSlots() {
  List<String> timeSlots = [];
  for (int hour = 0; hour < 24; hour++) {
    for (int minute = 0; minute < 60; minute += 30) {
      String hourString = ((hour / 12 == 0) ? 12 : hour % 12).toString().padLeft(2, '0');
      // String hourString = (hour % 12).toString().padLeft(2, '0');
      String minuteString = minute.toString().padLeft(2, '0');
      String amPm = hour < 12 ? 'AM' : 'PM';
      timeSlots.add('$hourString:$minuteString $amPm');
    }
  }
  return timeSlots;
}

String convertTo12HourFormat(String? time) {
  if(time ==null){
    return "12:00 AM";
  }
  if(time.isEmpty){
    return "12:00 AM";
  }


  final parts = time.split(':');
  int hour = int.parse(parts[0]);
  int minute = int.parse(parts[1]);
  String amPm = hour < 12 ? 'AM' : 'PM';
  hour = (hour % 12 == 0) ? 12 : hour % 12;
  String hourString = hour.toString().padLeft(2, '0');
  String minuteString = minute.toString().padLeft(2, '0');
  return '$hourString:$minuteString $amPm';
}
bool isSameDate(DateTime dateTime1, DateTime dateTime2) {
  return dateTime1.year == dateTime2.year &&
      dateTime1.month == dateTime2.month &&
      dateTime1.day == dateTime2.day;
}

void showToast(BuildContext context,String msg){
  Fluttertoast.showToast(msg: msg);
}

Future<Uint8List> compressImage(File imageFile) async {
  // Read the image from the file
  Uint8List imageBytes = imageFile.readAsBytesSync();

  // Decode the image
  img.Image? image = img.decodeImage(imageBytes);

  if (image != null) {
    // Resize the image (e.g., width: 600px, height will adjust to maintain aspect ratio)
    img.Image resizedImage = img.copyResize(image, width: 600);

    // Compress the image (JPEG format with 85% quality)
    Uint8List compressedImageBytes = img.encodeJpg(resizedImage, quality: 85);

    // Save the compressed image as a new file or overwrite the original file


    return compressedImageBytes;
  } else {
    throw Exception("Unable to decode the image.");
  }
}

String getDurationText(Duration? duration) {
  if(duration==null){
    return "0 min";
  }
  int days = duration.inDays;
  int hours = duration.inHours % 24;
  int minutes = duration.inMinutes % 60;

  String formattedDuration = '';

  if (days > 0) {
    if (days % 7 == 0) {
      formattedDuration += '${(days / 7).toInt()} w ';
    } else {
      formattedDuration += '$days d ';
    }
  }
  if (hours > 0) {
    formattedDuration += '$hours h ';
  }
  if (minutes > 0) {
    formattedDuration += '$minutes min';
  }
  if (formattedDuration.isEmpty) {
    return '0';
  }
  return formattedDuration;
}
String getDurationFullText(Duration? duration) {
  if(duration==null){
    return "0 min";
  }

  int days = duration.inDays;
  int hours = duration.inHours % 24;

  String formattedDuration = '';



  if(days~/7>0){
    formattedDuration += '${(days~/7).toString()} week ';

  }

    if (days % 7 != 0) {
      formattedDuration += '${(days % 7).toInt()} day ';
    }




    if ((days~/7)<1) {
      formattedDuration += '$hours hour ';
    }


  if (formattedDuration.isEmpty) {
    return '0 min';
  }
  return formattedDuration;
}

Color colorFromHexFlutter(String hexColor) {
  hexColor = hexColor.toUpperCase().replaceAll("#", "");
  if (hexColor.length == 6) {
    hexColor = "FF$hexColor"; // Add alpha if it's missing
  }
  return Color(int.parse(hexColor, radix: 16));
}

/// Converts a Color object to a hex string.
/// Returns a string in the format "#RRGGBB" (if no transparency) or "#AARRGGBB".
String colorToHexFlutter(Color color, {bool includeAlpha = true}) {
  String hexColor = color.value.toRadixString(16).padLeft(8, '0');
  return includeAlpha ? "#$hexColor" : "#${hexColor.substring(2)}";
}


String formatSecondsToDateTimeString(int seconds) {
  // Create a DateTime object from milliseconds
  DateTime date = DateTime.fromMillisecondsSinceEpoch((seconds*1000).toInt());

  // Format the DateTime to the desired format
  final DateFormat formatter = DateFormat('yyyy-MM-dd hh:mm a','en');
  return formatter.format(date);
}
String formatSecondsToDateString(int? seconds) {
  // Create a DateTime object from milliseconds
  if(seconds==null){
    return "";
  }

  DateTime date = DateTime.fromMillisecondsSinceEpoch((seconds*1000).toInt());

  // Format the DateTime to the desired format
  final DateFormat formatter = DateFormat('yyyy-MM-dd','en');
  return formatter.format(date);
}
String formatSecondsToTimeString(int seconds) {
  // Create a DateTime object from milliseconds
  DateTime date = DateTime.fromMillisecondsSinceEpoch((seconds*1000).toInt());

  // Format the DateTime to the desired format
  final DateFormat formatter = DateFormat('hh:mm a','en');
  return formatter.format(date);
}
DateTime formatSecondsToDateTime(int seconds) {
  // Create a DateTime object from milliseconds
  DateTime date = DateTime.fromMillisecondsSinceEpoch((seconds*1000).toInt());

  // Format the DateTime to the desired format

  return date;
}

String convertDateTimeToClosestTimeSlot(DateTime dateTime) {
  // Extract hour and minute
  int hour = dateTime.hour;
  int minute = dateTime.minute;

  // Round the minute to the nearest 30-minute slot
  minute = (minute % 30 < 15) ? (minute ~/ 30) * 30 : ((minute ~/ 30) + 1) * 30;
  if (minute == 60) {
    hour += 1;
    minute = 0;
  }

  // Adjust hour for 12-hour format
  int hour12 = hour % 12 == 0 ? 12 : hour % 12;
  String hourString = hour12.toString().padLeft(2, '0');
  String minuteString = minute.toString().padLeft(2, '0');
  String amPm = hour < 12 ? 'AM' : 'PM';

  // Construct the formatted time
  String formattedTime = '$hourString:$minuteString $amPm';

  // Find the closest match in the timeSlots list
  if (times.contains(formattedTime)) {
    return formattedTime;
  } else {
    return times.first;
  }
}

String toCamelCase(String input) {
  if (input.isEmpty) return input; // Handle empty strings
  return input[0].toUpperCase() + input.substring(1).toLowerCase();
}

// Helper class to hold status data
class AppointmentStatus {
  final String label;
  final String iconPath;

  AppointmentStatus(this.label, this.iconPath);
}

// Define a list of statuses with corresponding icon paths and labels
final appointmentStatusList = [
  AppointmentStatus("Pending", "assets/images/icons/status/pending.png"),
  AppointmentStatus("Approved", "assets/images/icons/status/approved.png"),
  AppointmentStatus("Canceled", "assets/images/icons/status/cancelled.png"),
  AppointmentStatus("Rejected", "assets/images/icons/status/rejected.png"),
  AppointmentStatus("Waiting", "assets/images/icons/status/waiting.png"),
];

// Define a list of statuses with corresponding icon paths and labels
final appointmentPaymentStatusList = [
  AppointmentStatus("Pending", "assets/images/icons/status/pending.png"),
  AppointmentStatus("Paid", "assets/images/icons/status/approved.png"),
  AppointmentStatus("Not Paid", "assets/images/icons/status/waiting.png"),
  AppointmentStatus("Canceled", "assets/images/icons/status/cancelled.png"),
];

String toSnakeCase(String input) {
  return input.toLowerCase().replaceAll(' ', '_');
}

String stringToCamelCase(String input) {
  List<String> words = input.split('_');
  String camelCase = words.first;
  for (int i = 1; i < words.length; i++) {
    camelCase += words[i][0].toUpperCase() + words[i].substring(1);
  }
  return camelCase.replaceAll('_', ' ');
}


String formatNumberWithPostfix(String stringNumber) {
  double number = double.tryParse(stringNumber) ?? 0.0;
  double absNumber = number.abs();

  String formatted;
  if (absNumber >= 1000000000) {
    formatted = '${(absNumber / 1000000000).toStringAsFixed(2)}B';
  } else if (absNumber >= 1000000) {
    formatted = '${(absNumber / 1000000).toStringAsFixed(2)}M';
  } else if (absNumber >= 1000) {
    formatted = '${(absNumber / 1000).toStringAsFixed(2)}K';
  } else {
    formatted = absNumber.toStringAsFixed(2);
  }

  return number < 0 ? '-$formatted' : formatted;
}

/// Helper to create a date range for a single day
DateTimeRange singleDayRange(DateTime date) {
  final start = DateTime(date.year, date.month, date.day); // Start of day
  final end = start.add(Duration(days: 1)).subtract(Duration(milliseconds: 1)); // Start of next day
  return DateTimeRange(start: start, end: end);
}/// Helper to create a date range for a single day
int? dateTimeToSeconds(DateTime? date) {

  if(date==null){
    return null;
  }
  return (date.millisecondsSinceEpoch/1000).toInt();
}

// Helper function to get app font style from context
TextStyle appFont(
  BuildContext context, {
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.normal,
  Color? color,
  double? letterSpacing,
  double? height,
  TextDecoration? decoration,
  FontStyle? fontStyle,
}) {
  final fontProvider = Provider.of<FontProvider>(context, listen: false);
  return fontProvider.getTextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
    height: height,
    decoration: decoration,
    fontStyle: fontStyle,
  );
}

// Keep old name for compatibility
TextStyle readexPro(
  BuildContext context, {
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.normal,
  Color? color,
  double? letterSpacing,
  double? height,
  TextDecoration? decoration,
  FontStyle? fontStyle,
}) {
  return appFont(
    context,
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    letterSpacing: letterSpacing,
    height: height,
    decoration: decoration,
    fontStyle: fontStyle,
  );
}