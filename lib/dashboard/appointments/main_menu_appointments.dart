import 'package:bookinzy/api/appointments/delete_appointment_api.dart';
import 'package:bookinzy/api/appointments/get_appointments_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/new_appointment.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/build_dropdown.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:bookinzy/widgets/text_direction.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainMenuAppointments extends StatefulWidget {
  const MainMenuAppointments({super.key});

  @override
  _MainMenuAppointmentsState createState() => _MainMenuAppointmentsState();
}

class _MainMenuAppointmentsState extends State<MainMenuAppointments> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final ScrollController _horizontalScroll =
      ScrollController(keepScrollOffset: true);

  List<AppointmentModel>? apiAppointments;

  List<AppointmentModel>? allAppointments;
  List<AppointmentModel>? today;
  List<AppointmentModel>? tomorrow;
  List<AppointmentModel>? yesterday;
  List<AppointmentModel>? thisMonth;
  List<AppointmentModel>? thisYear;

  int _currentIndex = 0;
  @override
  void initState() {
    getAppointments();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AppointmentProvider>(context, listen: false)
          .initializeData(null);
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getAppointments() async {
    // Fetch the appointments data
    apiAppointments = (await getAppointmentApi()) ?? [];
    reloadFilters();
  }

  @override
  Widget build(BuildContext context) {
    final appointmentProvider = Provider.of<AppointmentProvider>(context);

    List<CustomerModel> customers = appointmentProvider.customers;
    List<StaffModel> staffs = appointmentProvider.staffs;
    List<ServiceModel> services = appointmentProvider.services;

    List<AppointmentModel>? appointments = [];

    if (allAppointments != null) {
      switch (_currentIndex) {
        case 0: // All
          appointments = allAppointments!;
          break;
        case 2: // Today
          appointments = today;
          break;
        case 3: // Tomorrow
          appointments = tomorrow;
          break;
        case 4: // Yesterday
          appointments = yesterday;
          break;
        case 5: // This Month
          appointments = thisMonth;
          break;
        case 6: // This Year
          appointments = thisYear;
          break;
        default:
          appointments = allAppointments;
      }
    }

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () async {
            bool? check = await Navigator.of(context).push(CupertinoPageRoute(
                builder: (context) => NewAppointmentScreen()));

            if (check ?? false) {
              getAppointments();
            }
            /* showCupertinoModalPopup(
              context: context,
              builder: (context) {
                return CupertinoActionSheet(
                  actions: <Widget>[
                    CupertinoActionSheetAction(
                      child: Text('Add new Service',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: ()  {
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewSingleServiceScreen()));


                      },
                    ),
                    CupertinoActionSheetAction(
                      child: Text('Add new Category',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: () {
                        // Handle option 2
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewCategoryScreen()));

                      },
                    ),
                  ],
                  cancelButton: CupertinoActionSheetAction(
                    child: Text('Close',style: appFont(context, color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
                    isDefaultAction: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            );*/
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(),
                  style: appFont(context,
                      fontSize: 18, color: getCardColor(context))),
              SizedBox(
                width: 5,
              ),
              Icon(Icons.add, size: 30, color: getCardColor(context))
            ],
          ),
        ),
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
                      alignment: const AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            child: Icon(
                              Icons.arrow_back,
                              color: getIconColor(context),
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: const AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 50),
                          child: Text(
                            'appointments'.tr(),
                            style: appFont(context,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: const AlignmentDirectional(1.00, 0.00),
                      child: GestureDetector(
                        onTap: () {
                          showDownloadSheet();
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
                  height: 10,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            height: 0,
                          ),
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(
                              'appointmentsPageInfo'.tr(),
                              style: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  buildFilterOption(context, "All", 0,
                                      allAppointments?.length ?? 0),
                                  buildFilterOption(
                                      context, "Today", 2, today?.length ?? 0),
                                  buildFilterOption(context, "Tomorrow", 3,
                                      tomorrow?.length ?? 0),
                                  buildFilterOption(context, "Yesterday", 4,
                                      yesterday?.length ?? 0),
                                  buildFilterOption(context, "This Month", 5,
                                      thisMonth?.length ?? 0),
                                  buildFilterOption(context, "This Year", 6,
                                      thisYear?.length ?? 0),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 50,
                                  child: TextFormField(
                                    controller: searchController,
                                    obscureText: false,
                                    readOnly: true,
                                    onTap: () {
                                      openFilterBottomSheet(context);
                                    },
                                    decoration: InputDecoration(
                                      hintText: 'appointmentsFilterInfo'.tr(),
                                      hintStyle: appFont(context,
                                          fontSize: 14,
                                          fontWeight: FontWeight.normal,
                                          color:
                                              getSecondaryTextColor(context)),
                                      prefixIcon: Icon(
                                        Icons.search,
                                        color: getIconColor(context),
                                      ),
                                      contentPadding:
                                          EdgeInsets.symmetric(horizontal: 12),
                                      disabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: getDividerColor(context),
                                          width: 0.6,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: getDividerColor(context),
                                          width: 0.6,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: getDividerColor(context),
                                          width: 0.6,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: getDividerColor(context),
                                          width: 0.3,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: getDividerColor(context),
                                          width: 0.3,
                                        ),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      filled: true,
                                      fillColor: getCardColor(context),
                                    ),
                                    style: appFont(
                                      context,
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              GestureDetector(
                                onTap: () {
                                  openFilterBottomSheet(context);
                                },
                                child: Container(
                                  height: 50,
                                  width: 50,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: getDividerColor(context),
                                        width: 0.6,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside,
                                        style: BorderStyle.solid),
                                    borderRadius: BorderRadius.circular(6),
                                    color: getCardColor(context),
                                  ),
                                  child: Center(
                                    child: Icon(Icons.filter_list_rounded,
                                        color: getIconColor(context)),
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Wrap(
                            spacing:
                                2.0, // Space between the chips horizontally
                            runSpacing: 2.0, // Space between rows vertically
                            children: [
                              // Display selected locations
                              ...filterLocations.map((location) {
                                return customChip(
                                  label: location.name ??
                                      "", // Assuming 'name' is the field to display
                                  onDeleted: () {
                                    setState(() {
                                      filterLocations.remove(location);
                                    });
                                    reloadFilters();
                                  },
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                );
                              }),

                              // Display selected services
                              ...filterServices.map((service) {
                                return customChip(
                                  label: service.name ??
                                      "", // Assuming 'serviceName' is the field to display
                                  onDeleted: () {
                                    setState(() {
                                      filterServices.remove(service);
                                    });
                                    reloadFilters();
                                  },
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                );
                              }),

                              // Display selected customers
                              ...filterCustomers.map((customer) {
                                return customChip(
                                  label: customer.firstName ??
                                      "", // Assuming 'name' is the field to display
                                  onDeleted: () {
                                    setState(() {
                                      filterCustomers.remove(customer);
                                    });
                                    reloadFilters();
                                  },
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                );
                              }),

                              // Display selected statuses
                              ...filterStatus.map((status) {
                                return customChip(
                                  label: status,
                                  onDeleted: () {
                                    setState(() {
                                      filterStatus.remove(status);
                                    });
                                    reloadFilters();
                                  },
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                );
                              }),
                              if (filterLocations.isNotEmpty ||
                                  filterStaffs.isNotEmpty ||
                                  filterServices.isNotEmpty ||
                                  filterCustomers.isNotEmpty ||
                                  filterStatus.isNotEmpty)
                                SizedBox(
                                  height: 32,
                                  child: TextButton(
                                    onPressed: () {
                                      setState(() {
                                        filterLocations.clear();
                                        filterStaffs.clear();
                                        filterServices.clear();
                                        filterCustomers.clear();
                                        filterStatus.clear();
                                      });
                                      reloadFilters();
                                    },
                                    style: TextButton.styleFrom(
                                      elevation: 5,
                                      padding: EdgeInsets.symmetric(
                                          vertical: 0.0,
                                          horizontal: 3.0), // Adjusted padding

                                      backgroundColor: getTextColor(
                                          context), // Replace `primaryColor`
                                    ),
                                    child: Text('resetAll'.tr(),
                                        style: appFont(context,
                                            fontSize: 12,
                                            color: getCardColor(context))),
                                  ),
                                ),

                              // Reset All Button
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Divider(
                            height: 1,
                            color: getDividerColor(context),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                color: getCardColor(context),
                                child: Column(children: [
                                  Container(
                                    width: 80,
                                    height: 24,
                                    padding: EdgeInsets.only(
                                        top: 2, bottom: 2, left: 10),
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "ID",
                                      style: appFont(context,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: getTextColor(context)),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                  SizedBox(
                                      width: 80,
                                      child: Divider(
                                        height: 1,
                                        color: getDividerColor(context),
                                      )),
                                  appointments != null
                                      ? Column(
                                          children: (appointments
                                              .map((e) => Column(
                                                    children: [
                                                      GestureDetector(
                                                        onTap: () {
                                                          Navigator.of(context).push(
                                                              CupertinoPageRoute(
                                                                  builder: (context) =>
                                                                      ViewAppointment(
                                                                          appointment:
                                                                              e)));
                                                        },
                                                        child: Container(
                                                          width: 80,
                                                          height: 50,
                                                          padding:
                                                              EdgeInsets.only(
                                                                  top: 2,
                                                                  bottom: 2,
                                                                  left: 10),
                                                          alignment: Alignment
                                                              .centerLeft,
                                                          child: Text(
                                                            e.id?.toString() ??
                                                                "0",
                                                            style: appFont(
                                                                context,
                                                                fontSize: 16,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                color:
                                                                    primaryColor),
                                                            textAlign:
                                                                TextAlign.start,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                          width: 80,
                                                          child: Divider(
                                                            height: 1,
                                                          )),
                                                    ],
                                                  ))
                                              .toList()),
                                        )
                                      : SizedBox.shrink()
                                ]),
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  controller: _horizontalScroll,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "date".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "customer".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "staff".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "service".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "payment".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "duration".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          Container(
                                            width: 100,
                                            height: 24,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "createdAt".tr(),
                                              style: appFont(context,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: getTextColor(context)),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 50,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                          width: 750,
                                          child: Divider(
                                            height: 1,
                                          )),
                                      appointments != null
                                          ? Column(
                                              children: appointments
                                                  .map((e) => Column(
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              Navigator.of(context).push(
                                                                  CupertinoPageRoute(
                                                                      builder: (context) =>
                                                                          ViewAppointment(
                                                                            appointment:
                                                                                e,
                                                                          )));
                                                            },
                                                            child: Row(
                                                              children: [
                                                                Container(
                                                                  width: 100,
                                                                  height: 50,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    e.startsAt !=
                                                                            null
                                                                        ? formatSecondsToDateTimeString(
                                                                            e.startsAt!)
                                                                        : "0000-00-00 00:00 AM",
                                                                    textDirection:
                                                                        leftToRightDirection,
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 24,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    (customers.where((element) =>
                                                                                element.id ==
                                                                                e.customerId))
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.firstName ??
                                                                        "No Name",
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 24,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    (staffs.where((element) =>
                                                                                element.id ==
                                                                                e.staffId))
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.name ??
                                                                        "No Name",
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 24,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    (services.where((element) =>
                                                                                element.id ==
                                                                                e.serviceId))
                                                                            .toList()
                                                                            .firstOrNull
                                                                            ?.name ??
                                                                        "No Name",
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 24,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    double.parse((services.where((element) => element.id == e.serviceId)).toList().firstOrNull?.price ??
                                                                            "00.0000")
                                                                        .toStringAsFixed(
                                                                            2),
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 24,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    "${(services.where((element) => element.id == e.serviceId)).toList().firstOrNull?.duration ?? 0}m",
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                Container(
                                                                  width: 100,
                                                                  height: 50,
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          top:
                                                                              2,
                                                                          bottom:
                                                                              2,
                                                                          left:
                                                                              10),
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Text(
                                                                    e.createdAt !=
                                                                            null
                                                                        ? formatSecondsToDateTimeString(
                                                                            int.parse(e.createdAt!))
                                                                        : "0000-00-00 00:00 AM",
                                                                    textDirection:
                                                                        leftToRightDirection,
                                                                    style: appFont(
                                                                        context,
                                                                        fontSize:
                                                                            13,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w400,
                                                                        color: getTextColor(
                                                                            context)),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                  ),
                                                                ),
                                                                GestureDetector(
                                                                  onTap:
                                                                      () async {
                                                                    await showAppointmentOptionsPopupMenu(
                                                                        context,
                                                                        e);
                                                                    getAppointments();
                                                                  },
                                                                  child:
                                                                      SizedBox(
                                                                    width: 50,
                                                                    child: Image
                                                                        .asset(
                                                                      "assets/images/ellipsis.png",
                                                                      height:
                                                                          20,
                                                                      width: 20,
                                                                      color: getIconColor(
                                                                          context),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          SizedBox(
                                                              width: 750,
                                                              child: Divider(
                                                                height: 1,
                                                              )),
                                                        ],
                                                      ))
                                                  .toList(),
                                            )
                                          : SizedBox.shrink()
                                    ],
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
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

  // Generalized Chip Widget
  Widget customChip({
    required String label,
    required VoidCallback onDeleted,
    required Color backgroundColor,
  }) {
    return SizedBox(
      height: 32,
      child: Chip(
        label: Text(label),
        deleteIcon: Icon(
          Icons.close,
          size: 17,
          color: getCardColor(context),
        ), // Adjusted size of delete icon
        onDeleted: onDeleted,
        backgroundColor: backgroundColor,
        labelStyle: appFont(context,
            color: getCardColor(context),
            fontSize: 11), // Adjusted label text size
        padding: EdgeInsets.symmetric(
            horizontal: 0.0, vertical: 0.0), // Adjusted padding
      ),
    );
  }

  void openFilterBottomSheet(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      enableDrag: true,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return FractionallySizedBox(
          heightFactor: 0.8,
          child: MyFilterBottomSheet(
            filterLocations: filterLocations,
            filterStaffs: filterStaffs,
            filterServices: filterServices,
            filterCustomers: filterCustomers,
            filterStatus: filterStatus,
          ),
        );
      },
    );

    // Update base widget variables with the returned values
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        filterLocations = result['locations'] ?? [];
        filterStaffs = result['staffs'] ?? [];
        filterServices = result['services'] ?? [];
        filterCustomers = result['customers'] ?? [];
        filterStatus = result['status'] ?? [];
      });
      reloadFilters();
    }
  }

  void showDownloadSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'exportCSV'.tr(),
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
                'importCSV'.tr(),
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

  void showSortSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: SizedBox(
                  height: 70,
                  child: Center(
                      child: Text(
                    'sortBy'.tr(),
                    style: appFont(context,
                        color: primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ))),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'ID',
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
                'customerName'.tr(),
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
            CupertinoActionSheetAction(
              child: Text(
                'phone'.tr(),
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
            CupertinoActionSheetAction(
              child: Text(
                'lastAppointment'.tr(),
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
            CupertinoActionSheetAction(
              child: Text(
                'gender'.tr(),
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
            CupertinoActionSheetAction(
              child: Text(
                'dateOfBirth'.tr(),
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

  Future<void> showAppointmentOptionsPopupMenu(
      BuildContext context, AppointmentModel e) async {
    // final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    await showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'info'.tr(),
                style: appFont(context,
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                bool? check = await Navigator.of(context).push(
                    CupertinoPageRoute(
                        builder: (context) => ViewAppointment(appointment: e)));

                if (check ?? false) {
                  getAppointments();
                }

                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'delete'.tr(),
                style: appFont(context,
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                await showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SwipeableButtonSheet(delete: () async {
                      await deleteAppointmentApi(appointmentId: e.id ?? 0);
                    });
                  },
                );
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'edit'.tr(),
                style: appFont(context,
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                bool? check =
                    await Navigator.of(context).push(CupertinoPageRoute(
                        builder: (context) => NewAppointmentScreen(
                              appointmentModel: e,
                            )));

                if (check ?? false) {
                  getAppointments();
                }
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

  List<LocationModel> filterLocations = [];
  List<StaffModel> filterStaffs = [];
  List<ServiceModel> filterServices = [];
  List<CustomerModel> filterCustomers = [];
  List<String> filterStatus = [];

  Widget buildFilterOption(
      BuildContext context, String label, int index, int count) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        width: MediaQuery.of(context).size.width / 5,
        decoration: BoxDecoration(
          color: _currentIndex == index
              ? getTextColor(context)
              : Colors.transparent,
          border: Border.all(
            color: _currentIndex == index
                ? getTextColor(context)
                : getDividerColor(context),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
        child: Center(
          child: Column(
            children: [
              Text(
                label,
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
              Divider(color: getDividerColor(context)),
              Text(
                count.toString(),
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
            ],
          ),
        ),
      ),
    );
  }

  void reloadFilters() {
    // Apply filters based on the selected filter lists
    List<AppointmentModel> filteredAppointments = apiAppointments ?? [];

    if (filterLocations.isNotEmpty) {
      filteredAppointments = filteredAppointments
          .where((appointment) => filterLocations
              .any((location) => location.id == appointment.locationId))
          .toList();
    }

    if (filterStaffs.isNotEmpty) {
      filteredAppointments = filteredAppointments
          .where((appointment) =>
              filterStaffs.any((staff) => staff.id == appointment.staffId))
          .toList();
    }

    if (filterServices.isNotEmpty) {
      filteredAppointments = filteredAppointments
          .where((appointment) => filterServices
              .any((service) => service.id == appointment.serviceId))
          .toList();
    }

    if (filterCustomers.isNotEmpty) {
      filteredAppointments = filteredAppointments
          .where((appointment) => filterCustomers
              .any((customer) => customer.id == appointment.customerId))
          .toList();
    }

    if (filterStatus.isNotEmpty) {
      filteredAppointments = filteredAppointments
          .where((appointment) =>
              filterStatus.contains(toCamelCase(appointment.status ?? "")))
          .toList();
    }

    today = filterToday(filteredAppointments);
    tomorrow = filterTomorrow(filteredAppointments);
    yesterday = filterYesterday(filteredAppointments);
    thisMonth = filterThisMonth(filteredAppointments);
    thisYear = filterThisYear(filteredAppointments);

    allAppointments = filteredAppointments;

    // Notify the UI to rebuild with the updated filtered data
    setState(() {});
  }
}

class MyFilterBottomSheet extends StatefulWidget {
  final List<LocationModel> filterLocations;
  final List<StaffModel> filterStaffs;
  final List<ServiceModel> filterServices;
  final List<CustomerModel> filterCustomers;
  final List<String> filterStatus;

  const MyFilterBottomSheet({
    super.key,
    required this.filterLocations,
    required this.filterStaffs,
    required this.filterServices,
    required this.filterCustomers,
    required this.filterStatus,
  });

  @override
  _MyFilterBottomSheetState createState() => _MyFilterBottomSheetState();
}

class _MyFilterBottomSheetState extends State<MyFilterBottomSheet> {
  late List<LocationModel> selectedLocations;
  late List<StaffModel> selectedStaffs;
  late List<ServiceModel> selectedServices;
  late List<CustomerModel> selectedCustomers;
  late List<String> selectedStatus;

  @override
  void initState() {
    super.initState();
    // Initialize selected filters with the passed values
    selectedLocations = List.from(widget.filterLocations);
    selectedStaffs = List.from(widget.filterStaffs);
    selectedServices = List.from(widget.filterServices);
    selectedCustomers = List.from(widget.filterCustomers);
    selectedStatus = List.from(widget.filterStatus);
  }

  Future<void> _openCustomerSearch(List<CustomerModel> allCustomers) async {
    final customer = await showSearch<CustomerModel?>(
      context: context,
      delegate: CustomerSearchDelegate(
        allCustomers: allCustomers,
        alreadySelected: selectedCustomers,
      ),
    );

    if (customer != null &&
        !selectedCustomers.any((c) => c.id == customer.id)) {
      setState(() {
        selectedCustomers.add(customer);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final appointmentProvider = Provider.of<AppointmentProvider>(context);

    List<LocationModel> allLocations = appointmentProvider.locations;
    List<StaffModel> allStaffs = appointmentProvider.staffs;
    List<ServiceModel> allServices = appointmentProvider.services;
    List<CustomerModel> allCustomers = appointmentProvider.customers;
    List<String> allStatus = buildStatusLabelsItems();

    final filters = {
      'Status': {
        'selected': selectedStatus,
        'all': allStatus..addAll(["Upcoming", "Finished"]),
        'displayKey': null
      },
      'Staff': {
        'selected': selectedStaffs,
        'all': allStaffs,
        'displayKey': "name"
      },
      'Customer': {
        'selected': selectedCustomers,
        'all': allCustomers,
        'displayKey': "first_name"
      },
      'Location': {
        'selected': selectedLocations,
        'all': allLocations,
        'displayKey': "name"
      },
      'Service': {
        'selected': selectedServices,
        'all': allServices,
        'displayKey': "name"
      },
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('Filters', style: appFont(context)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {
                Navigator.pop(context, {
                  'locations': selectedLocations,
                  'staffs': selectedStaffs,
                  'services': selectedServices,
                  'customers': selectedCustomers,
                  'status': selectedStatus,
                });
              },
              style: TextButton.styleFrom(
                elevation: 5,
                backgroundColor: primaryColor, // Replace `primaryColor`
              ),
              child: Text(
                'apply'.tr(),
                style: appFont(context, color: getCardColor(context)),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            ...filters.entries.map((filter) {
              // existing chips-based filters
              final selected = filter.value['selected'] as List<dynamic>;
              final all = filter.value['all'] as List<dynamic>;
              final displayKey = filter.value['displayKey'] as String?;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      filter.key,
                      style: appFont(context,
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    if (filter.key == 'Customer')
                      Wrap(
                        spacing: 8.0,
                        runSpacing: 4.0,
                        children: [
                          ...selectedCustomers.map((customer) {
                            return Chip(
                              label: Text(customer.firstName ?? ""),
                              onDeleted: () {
                                setState(() {
                                  selectedCustomers.remove(customer);
                                });
                              },
                            );
                          }),
                          GestureDetector(
                            onTap: () {
                              _openCustomerSearch(
                                  appointmentProvider.customers);
                            },
                            child: Chip(
                              avatar: Icon(Icons.add,
                                  size: 18, color: Colors.white),
                              label: Text(
                                'Select',
                                style: appFont(context,
                                    color: getCardColor(context)),
                              ),
                              backgroundColor: theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    if (filter.key != 'Customer')
                      Wrap(
                        spacing: 8.0,
                        children: all.map<Widget>((item) {
                          final displayName = displayKey != null
                              ? item.toJson()[displayKey]
                              : item.toString();
                          bool isSelected = selected.contains(item);

                          return ChoiceChip(
                            label: Text(displayName),
                            selected: isSelected,
                            onSelected: (selectedState) {
                              setState(() {
                                if (selectedState) {
                                  /*  if(item=="Upcoming"){
                                  selected.clear();
                                }
                                if(item=="Finished"){
                                  selected.clear();
                                }*/
                                  selected.add(item);
                                } else {
                                  selected.remove(item);
                                }
                              });
                            },
                            selectedColor: theme.primaryColor.withOpacity(0.2),
                            labelStyle: appFont(
                              context,
                              color: isSelected
                                  ? theme.primaryColor
                                  : getTextColor(context),
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class CustomerSearchDelegate extends SearchDelegate<CustomerModel?> {
  final List<CustomerModel> allCustomers;
  final List<CustomerModel> alreadySelected;
  final bool isFromAppointment;

  CustomerSearchDelegate(
      {required this.allCustomers,
      required this.alreadySelected,
      this.isFromAppointment = false});

  @override
  String get searchFieldLabel => 'Search customers';

  @override
  List<Widget> buildActions(BuildContext context) => [
        if (query.isNotEmpty)
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () => query = '',
          ),
        if (isFromAppointment)
          GestureDetector(
            onTap: () {
              close(context, null);
              Navigator.of(context).push(CupertinoPageRoute(
                  builder: (context) => (AddClientScreen(
                        isFromAppointment: true,
                      ))));
              /* Navigator.of(context).pushReplacement(CupertinoPageRoute(
                    builder: (context) => AddClientScreen()));*/
            },
            child: Container(
              margin: const EdgeInsets.all(8),
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: getTextColor(context),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
          ),
      ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) {
    final filtered = allCustomers.where((customer) {
      final q = query.toLowerCase();
      return (customer.firstName?.toLowerCase().contains(q) ?? false) ||
          (customer.lastName?.toLowerCase().contains(q) ?? false) ||
          (customer.phoneNumber?.toLowerCase().contains(q) ?? false) ||
          (customer.email?.toLowerCase().contains(q) ?? false);
    }).toList();

    return ListView.separated(
      itemCount: filtered.length,
      itemBuilder: (_, index) {
        final customer = filtered[index];
        final isSelected = alreadySelected.any((c) => c.id == customer.id);

        return ListTile(
          title: Text(
            '${customer.firstName} ${customer.lastName}',
            style: appFont(context, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
              '${customer.email ?? ""} • ${customer.phoneNumber ?? ""}',
              style: appFont(context)),
          trailing: isSelected
              ? const Icon(Icons.check_circle, color: Colors.green)
              : null,
          onTap: () => close(context, customer),
        );
      },
      separatorBuilder: (context, index) =>
          Divider(color: getDividerColor(context)), // Divider between each item
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
}

List<AppointmentModel> filterAppointments({
  required List<AppointmentModel> appointments,
  required DateTimeRange dateRange,
}) {
  return appointments.where((appointment) {
    final dateTimes = [
      formatSecondsToDateTime(int.parse(appointment.createdAt ?? "0")),
      formatSecondsToDateTime(appointment.startsAt ?? 0),
      formatSecondsToDateTime(appointment.endsAt ?? 0),
      formatSecondsToDateTime(appointment.busyFrom ?? 0),
      formatSecondsToDateTime(appointment.busyTo ?? 0),
    ];

    // Check if any date falls within the range
    return dateTimes.any((dateTime) {
      return dateTime.isAfter(dateRange.start) &&
          dateTime.isBefore(dateRange.end);
    });
  }).toList();
}

/// Filters for specific periods
List<AppointmentModel> filterToday(List<AppointmentModel> appointments) {
  return filterAppointments(
    appointments: appointments,
    dateRange: singleDayRange(DateTime.now()),
  );
}

List<AppointmentModel> filterTomorrow(List<AppointmentModel> appointments) {
  return filterAppointments(
    appointments: appointments,
    dateRange: singleDayRange(DateTime.now().add(Duration(days: 1))),
  );
}

List<AppointmentModel> filterYesterday(List<AppointmentModel> appointments) {
  return filterAppointments(
    appointments: appointments,
    dateRange: singleDayRange(DateTime.now().subtract(Duration(days: 1))),
  );
}

List<AppointmentModel> filterThisMonth(List<AppointmentModel> appointments) {
  final now = DateTime.now();
  final start = DateTime(now.year, now.month); // Start of the month
  final end = DateTime(now.year, now.month + 1); // Start of next month
  return filterAppointments(
    appointments: appointments,
    dateRange: DateTimeRange(start: start, end: end),
  );
}

List<AppointmentModel> filterThisYear(List<AppointmentModel> appointments) {
  final now = DateTime.now();
  final start = DateTime(now.year); // Start of the year
  final end = DateTime(now.year + 1); // Start of next year
  return filterAppointments(
    appointments: appointments,
    dateRange: DateTimeRange(start: start, end: end),
  );
}
