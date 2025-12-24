import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_payment_info.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_receipt.dart';
import 'package:bookinzy/enums/payment_status_enum.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:bookinzy/widgets/text_direction.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class ViewAppointmentDetailTab extends StatefulWidget {
  AppointmentModel appointment;

  ViewAppointmentDetailTab({super.key, required this.appointment});

  @override
  State<ViewAppointmentDetailTab> createState() =>
      _ViewAppointmentDetailTabState();
}

class _ViewAppointmentDetailTabState extends State<ViewAppointmentDetailTab> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final bool _allowLogin = false;

  String? _selectedCategory;

  final List<String> _categories = ["Hair", "Shave", "Massage"];

  final TextEditingController _dateController = TextEditingController();

  String? selectedTime2;

  bool checkboxValue = false;

  List<String> times = generateTimeSlots();

  @override
  Widget build(BuildContext context) {
    AppointmentModel appointment = widget.appointment;
    AppointmentStatus? status = appointmentStatusList
        .where((element) => element.label.toLowerCase() == appointment.status)
        .firstOrNull;

    final appointmentProvider = Provider.of<AppointmentProvider>(context);
    LocationModel? location = appointmentProvider.locations
        .where((element) => element.id == appointment.locationId)
        .firstOrNull;
    ServiceModel? service = appointmentProvider.services
        .where((element) => element.id == appointment.serviceId)
        .firstOrNull;
    StaffModel? staff = appointmentProvider.staffs
        .where((element) => element.id == appointment.staffId)
        .firstOrNull;
    CustomerModel? customer = appointmentProvider.customers
        .where((element) => element.id == appointment.customerId)
        .firstOrNull;

    print(location?.image ?? "No");
    print(service?.image ?? "No");
    print(staff?.profileImage ?? "No");

    String? servicePrice = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "service_price")
        .firstOrNull
        ?.price;
    String? serviceExtra = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "service_extra")
        .firstOrNull
        ?.price;
    String? discount = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "discount")
        .firstOrNull
        ?.price;
    String? tax = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "tax-1")
        .firstOrNull
        ?.price;

    double total = (double.tryParse(servicePrice ?? "") ?? 0.00) +
        (double.tryParse(serviceExtra ?? "") ?? 0.00) -
        (double.tryParse(discount ?? "") ?? 0.00);
    double totalWithTax = total + (double.tryParse(tax ?? "") ?? 0.00);
    double paidAmount =
        (double.tryParse(appointment.paidAmount ?? "0.00") ?? 0.00);
    double dueAmount = (totalWithTax -
        (double.tryParse(appointment.paidAmount ?? "0.00") ?? 0.00));

    PaymentStatus? paymentStatusExtension =
        PaymentStatusExtension.fromString(appointment.paymentStatus);

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 20,
          ),
          Container(
            color: primaryColor,
            child: ExpandablePanel(
              controller: ExpandableController(initialExpanded: true),
              theme: ExpandableThemeData(
                iconColor: getCardColor(context),
                iconSize: 25,
                iconPadding: EdgeInsets.zero,
                collapseIcon: Icons.keyboard_arrow_down,
                expandIcon: Icons.keyboard_arrow_up,
              ),
              header: Container(
                decoration: BoxDecoration(color: primaryColor),
                child: Row(
                  children: [
                    SizedBox(
                      width: 15,
                      height: 28,
                    ),
                    Text(
                      'bookingDetails'.tr(),
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getCardColor(context)),
                    ),
                  ],
                ),
              ),
              collapsed: SizedBox.shrink(),
              expanded: Container(
                color: getCardColor(context),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("Appointment ID:")),
                        ),
                        Text(
                          appointment.id?.toString() ?? "",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        Spacer(),
                        Column(
                          children: [
                            Container(
                              width: 125,
                              padding: EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 8),
                              decoration:
                                  BoxDecoration(color: getSecondaryTextColor(context)),
                              child: Column(
                                children: [
                                  Text(
                                    "${"createdAt".tr()} ${formatSecondsToDateString(int.parse(appointment.createdAt ?? "0"))}",
                                    textDirection: leftToRightDirection,
                                    style: TextStyle(
                                        fontSize: 10, color: getCardColor(context)),
                                  ),
                                  Text(
                                    formatSecondsToTimeString(int.parse(appointment.createdAt ?? "0")),
                                    // "12:00:00 AM",
                                    textDirection: leftToRightDirection,
                                    style: TextStyle(
                                        fontSize: 10, color: getCardColor(context)),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 125,
                              padding: EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 8),
                              decoration:
                                  BoxDecoration(color: getDividerColor(context)),
                              child: Center(
                                  child: Text(
                                //   "2 days, 5 hours ago",
                                "${getDurationFullText(DateTimeRange(
                                            start: formatSecondsToDateTime(
                                                int.parse(
                                                    appointment.createdAt ??
                                                        "0")),
                                            end: DateTime.now())
                                        .duration)}ago",
                                style: TextStyle(
                                    fontSize: 10, color: Colors.black),
                              )),
                            ),
                          ],
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("Status")),
                        ),
                        Image.asset(
                          status?.iconPath ??
                              "assets/images/icons/status/waiting.png",
                          height: 17,
                          width: 17,
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(status?.label ?? ""),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("location1".tr())),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: CircularAvatar(
                            radius: 20,
                            url: location?.image,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(child: Text(location?.name ?? "")),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("service".tr())),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child:
                              CircularAvatar(radius: 20, url: service?.image),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(child: Text(service?.name ?? "")),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("staff1".tr())),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: CircularAvatar(
                            radius: 20,
                            url: staff?.profileImage,
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(child: Text(staff?.name ?? "")),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              SizedBox(width: 120, child: Text("dateAndTime".tr())),
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        Expanded(
                          child: Text(
                            formatSecondsToDateTimeString(
                                appointment.startsAt ?? 0),
                            textDirection: leftToRightDirection,
                            style: TextStyle(fontSize: 10),
                          ),
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        if (formatSecondsToDateTime(appointment.startsAt ?? 0)
                            .isAfter(DateTime.now()))
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(color: Colors.green),
                            child: Column(
                              children: [
                                Text(
                                  "coming".tr(),
                                  style: TextStyle(
                                      fontSize: 8,
                                      color: getCardColor(context),
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  "${getDurationText(DateTimeRange(start: DateTime.now(), end: formatSecondsToDateTime(appointment.startsAt ?? 0)).duration)} Left",
                                  style: TextStyle(
                                      fontSize: 8,
                                      color: getCardColor(context),
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("duration1".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          getDurationText(
                              Duration(minutes: service?.duration ?? 0)),
                          style: TextStyle(fontSize: 12),
                        ),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("method".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          appointment.paymentMethod ?? "",
                          style: TextStyle(fontSize: 12),
                        ),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("paymentStatus".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(color: Colors.red),
                          child: Column(
                            children: [
                              Text(
                                appointment.paymentStatus ?? "",
                                style: TextStyle(
                                    fontSize: 10,
                                    color: getCardColor(context),
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                      ],
                    ),
                    Divider(),
                  ],
                ),
              ),
            ),
          ),
          Container(
            color: primaryColor,
            child: ExpandablePanel(
              controller: ExpandableController(initialExpanded: true),
              theme: ExpandableThemeData(
                iconColor: getCardColor(context),
                iconSize: 25,
                iconPadding: EdgeInsets.zero,
                collapseIcon: Icons.keyboard_arrow_down,
                expandIcon: Icons.keyboard_arrow_up,
              ),
              header: Container(
                decoration: BoxDecoration(color: primaryColor),
                child: Row(
                  children: [
                    SizedBox(
                      width: 15,
                      height: 28,
                    ),
                    Text(
                      'customerDetails'.tr(),
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getCardColor(context)),
                    ),
                  ],
                ),
              ),
              collapsed: SizedBox.shrink(),
              expanded: Container(
                color: getCardColor(context),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("customerName1".tr())),
                        ),
                        Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: CircularAvatar(
                                  radius: 12, url: customer?.profileImage),
                            ),
                            SizedBox(
                              width: 0,
                            ),
                            Text(customer?.firstName ?? ""),
                          ],
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              status?.iconPath ??
                                  "assets/images/icons/status/waiting.png",
                              height: 17,
                              width: 17,
                            ),
                            Icon(
                              Icons.person,
                              size: 20,
                            ),
                            Text(appointment.weight?.toString() ?? "")
                          ],
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("customerGender".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          customer?.gender ?? "",
                          style: TextStyle(fontSize: 12),
                        ),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("customerPhone".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          customer?.phoneNumber ?? "",
                          style: TextStyle(fontSize: 12),
                        ),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("customerEmail".tr())),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          customer?.email ?? "",
                          style: TextStyle(fontSize: 12),
                        ),
                        Spacer(),
                      ],
                    ),
                    /*  Divider(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        children: [
                          Text(
                            "+Add another customer",
                            style: TextStyle(
                                fontSize: 14,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                decorationColor: primaryColor),
                          ),
                          Spacer(),
                          Text(
                            "+",
                            style: TextStyle(
                                fontSize: 16,
                                color: primaryColor,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                decorationColor: primaryColor),
                          ),
                        ],
                      ),
                    ),*/
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            color: getCardColor(context),
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Icon(Icons.access_time_filled_sharp),
                SizedBox(
                  width: 5,
                ),
                Text("dateAndTime".tr()),
                SizedBox(
                  width: 5,
                ),
                Spacer(),
                Text(
                  formatSecondsToDateTimeString(appointment.startsAt ?? 0),
                  textDirection: leftToRightDirection,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  "edit".tr(),
                  style: TextStyle(
                      fontSize: 14,
                      color: primaryColor,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
                      decorationColor: primaryColor),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            color: getCardColor(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    service?.name ?? "",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "${formatSecondsToTimeString(appointment.startsAt ?? 0)} - ${formatSecondsToTimeString((appointment.startsAt ?? 0) + ((service?.duration ?? 0) * 60))} (${getDurationText(Duration(minutes: service?.duration ?? 0))})",
                    textDirection: leftToRightDirection,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(staff?.name ?? ""),
                ),
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                          width: 120,
                          child: Text(
                              "SAR ${double.tryParse(service?.price ?? "0")?.toStringAsFixed(2) ?? ""}")),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 4.0, horizontal: 20),
                      color: Colors.black38,
                      child: Text(
                        "1X",
                        style: TextStyle(color: getCardColor(context), fontSize: 14),
                      ),
                    ),
                  ],
                ),
                /* Divider(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      Text(
                        "+Add another service",
                        style: TextStyle(
                            fontSize: 14,
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: primaryColor),
                      ),
                      Spacer(),
                      Text(
                        "+",
                        style: TextStyle(
                            fontSize: 16,
                            color: primaryColor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            decorationColor: primaryColor),
                      ),
                    ],
                  ),
                ),*/
                SizedBox(
                  height: 5,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            color: primaryColor,
            child: ExpandablePanel(
              controller: ExpandableController(initialExpanded: true),
              theme: ExpandableThemeData(
                iconColor: getCardColor(context),
                iconSize: 25,
                iconPadding: EdgeInsets.zero,
                collapseIcon: Icons.keyboard_arrow_down,
                expandIcon: Icons.keyboard_arrow_up,
              ),
              header: Container(
                decoration: BoxDecoration(color: primaryColor),
                child: Row(
                  children: [
                    SizedBox(
                      width: 15,
                      height: 28,
                    ),
                    Text(
                      'paymentDetails'.tr(),
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getCardColor(context)),
                    ),
                  ],
                ),
              ),
              collapsed: SizedBox.shrink(),
              expanded: Container(
                color: getCardColor(context),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("servicePrice".tr())),
                        ),
                        Text(
                          "${double.tryParse(servicePrice ?? "")?.toStringAsFixed(2) ?? "0.00"} (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("extraPrice".tr())),
                        ),
                        Text(
                          "${double.tryParse(serviceExtra ?? "")?.toStringAsFixed(2) ?? "0.00"} (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("discount".tr())),
                        ),
                        Text(
                          "${double.tryParse(discount ?? "")?.toStringAsFixed(2) ?? "0.00"} (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              SizedBox(width: 120, child: Text("taxAndVat".tr())),
                        ),
                        Text(
                          "${double.tryParse(tax ?? "")?.toStringAsFixed(2) ?? "0.00"}  (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    /*Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(width: 120, child: Text("VAT:")),
                        ),
                        Text(
                          "0.00 (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),*/
                    Divider(height: 0.5),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                              width: 120, child: Text("totalAmount".tr())),
                        ),
                        Text(
                          "${totalWithTax.toStringAsFixed(2)} (SAR)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              SizedBox(width: 120, child: Text("paidAmount".tr())),
                        ),
                        Text(
                          "${paidAmount.toStringAsFixed(2)} (SAR)",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, color: Colors.green),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        if (paymentStatusExtension != null)
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 8),
                            decoration: BoxDecoration(
                                color: paymentStatusExtension.color),
                            child: Column(
                              children: [
                                Text(
                                  paymentStatusExtension.displayName,
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: getCardColor(context),
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        Spacer(),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                              SizedBox(width: 120, child: Text("dueAmount".tr())),
                        ),
                        Text(
                          "${dueAmount.toStringAsFixed(2)} (SAR)",
                          style: TextStyle(
                              fontWeight: FontWeight.w500, color: Colors.red),
                        ),

                        SizedBox(
                          width: 5,
                        ),
                        //Text("Create Payment Link",style: TextStyle(fontSize: 12,color: Colors.orange,fontWeight: FontWeight.bold,decoration: TextDecoration.underline,decorationColor: Colors.orange),),
                        Spacer(),
                      ],
                    ),
                    Divider(),
                  ],
                ),
              ),
            ),
          ),
          /*  Container(
            color: primaryColor,
            child: ExpandablePanel(
              controller: ExpandableController(initialExpanded: true),
              theme: ExpandableThemeData(
                iconColor: getCardColor(context),
                iconSize: 25,
                iconPadding: EdgeInsets.zero,
                collapseIcon: Icons.keyboard_arrow_down,
                expandIcon: Icons.keyboard_arrow_up,
              ),
              header: Container(
                decoration: BoxDecoration(color: primaryColor),
                child: Row(
                  children: [
                    SizedBox(
                      width: 15,
                      height: 28,
                    ),
                    Text(
                      'Create Payment Link',
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getCardColor(context)),
                    ),
                  ],
                ),
              ),
              collapsed: SizedBox.shrink(),
              expanded: Container(
                color: getCardColor(context),
                child: Column(
                  children: [
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Container(
                            height: 50,
                            padding: EdgeInsets.only(left: 10),
                            decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(6)),
                                border: Border.all(
                                  color: primaryColor,
                                  width: 0.6,
                                ),
                                color: getCardColor(context)),
                            child: DropdownButton<String>(
                              items: [
                                DropdownMenuItem(
                                  child: Text("Credit Card"),
                                  value: "Credit Card",
                                )
                              ],
                              isExpanded: true,
                              value: "Credit Card",
                              underline: SizedBox.shrink(),
                              style: appFont(context,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                              onChanged: (String? value) {},
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Expanded(
                          flex: 3,
                          child: TextButton(
                            onPressed: () async {},
                            style: TextButton.styleFrom(
                                elevation: 5, backgroundColor: primaryColor),
                            child: Text('Create Link',
                                style: TextStyle(fontSize: 16,color: getCardColor(context))),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Container(
                      padding:
                          EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                      decoration: BoxDecoration(color: Colors.grey.shade200),
                      child: Center(
                          child: Text(
                        "https://checkout.stripe.com/c/pay/cs_live_a1IJikGSrfqJbs89naow3beKtD6pCgdgVjdVl23V3W78HqsOnkwe4M98hu#fidkdWxOYHwnPyd1blppbHNgWjA0TE",
                        style: TextStyle(fontSize: 16, color: Colors.black54),
                      )),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () async {},
                        style: TextButton.styleFrom(
                            elevation: 5, backgroundColor: Colors.black26),
                        child: Text('Copy URL', style: TextStyle(fontSize: 14)),
                      ),
                    ),
                    Divider(),
                  ],
                ),
              ),
            ),
          ),*/
          SizedBox(
            height: 5,
          ),
          Container(
            height: 50,
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextButton(
                      onPressed: () async {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return SwipeableCompleteSheet();
                          },
                        );
                      },
                      style: TextButton.styleFrom(
                        elevation: 5,
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.green,
                      ),
                      child: Text('complete'.tr(),
                          style: TextStyle(fontSize: 14, color: getCardColor(context))),
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextButton(
                      onPressed: () async {
                        Navigator.of(context).push(CupertinoPageRoute(
                            builder: (context) => ViewAppointmentPaymentInfo(
                                  appointment: widget.appointment,
                                )));
                      },
                      style: TextButton.styleFrom(
                          elevation: 5,
                          padding: EdgeInsets.zero,
                          backgroundColor: getCardColor(context),
                          side: BorderSide(color: Colors.grey)),
                      child: Text('edit'.tr(),
                          style: TextStyle(fontSize: 14, color: Colors.black)),
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextButton(
                      onPressed: () async {
                        Navigator.of(context).push(CupertinoPageRoute(
                            builder: (context) => ViewAppointmentReceipt(
                                appointment: widget.appointment)));
                      },
                      style: TextButton.styleFrom(
                          elevation: 5,
                          padding: EdgeInsets.zero,
                          backgroundColor: primaryColor),
                      child: Text('viewReceipt'.tr(),
                          style: TextStyle(fontSize: 14, color: getCardColor(context))),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
