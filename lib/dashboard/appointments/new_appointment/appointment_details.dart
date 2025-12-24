import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/main_menu_appointments.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/simple_select_service.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/simple_select_staff.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/build_dropdown.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class AppointmentDetailTab extends StatefulWidget {
  Future<dynamic> Function(Widget) pushWid;

  AppointmentDetailTab(this.pushWid, {super.key});

  @override
  State<AppointmentDetailTab> createState() => _AppointmentDetailTabState();
}

class _AppointmentDetailTabState extends State<AppointmentDetailTab> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  List<String> filteredItems = [];
  final bool _allowLogin = false;

  String? _selectedCategory;

  final List<String> _categories = ["Hair", "Shave", "Massage"];

  final TextEditingController _dateController = TextEditingController();

  String? selectedTime2;

  bool checkboxValue = false;

  List<String> times = generateTimeSlots();

  @override
  Widget build(BuildContext context) {
    final appointmentProvider = Provider.of<AppointmentProvider>(context);
    // Reusable dropdown widget
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 20,
          ),
          buildDropdown<LocationModel>(
            label: 'location'.tr(),
            hint: 'select'.tr(),
            value: appointmentProvider.selectedLocation,
            list: appointmentProvider.locations,
            items: appointmentProvider.locations
                .map((e) =>
                    DropdownMenuItem(value: e, child: Text(e.name ?? "")))
                .toList(),
            onChanged: (value) => appointmentProvider.selectLocation(value!),
          ),
          const SizedBox(height: 25),
          buildDropdown<ServiceCategoryModel>(
              label: 'category'.tr(),
              hint: 'select'.tr(),
              value: appointmentProvider.selectedCategory,
              list: appointmentProvider.categories,
              items: appointmentProvider.categories
                  .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e.name ?? "")))
                  .toList(),
              onChanged: (value) {
                appointmentProvider.selectedService = null;
                appointmentProvider.selectCategory(value!);
              }),
          const SizedBox(height: 25),
          Text(
            'service'.tr(),
            style: appFont(context,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: getTextColor(context),
            ),
          ),
          const SizedBox(height: 10),
          NormalTextField(
            controller: TextEditingController()
              ..text = appointmentProvider.selectedService != null
                  ? appointmentProvider.selectedService?.name ?? ""
                  : "",
            onTap: () async {
              if (appointmentProvider.selectedService == null) {
                showToast(context, "Please select a category first");
              } else {
                if ((appointmentProvider.services.where((element) =>
                    element.categoryId ==
                    appointmentProvider.selectedCategory?.id)).isEmpty) {
                  showToast(context, "No Service found with this category");
                } else {
                  ServiceModel? service =
                      await Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => SimpleSelectService(
                                services: appointmentProvider.services
                                    .where((element) =>
                                        element.categoryId ==
                                        appointmentProvider
                                            .selectedCategory?.id)
                                    .toList(),
                              )));

                  if (service != null) {
                    appointmentProvider.selectService(service);
                    setState(() {});
                  }
                }
              }
            },
            readOnly: true,
            hintText: 'select'.tr(),
            postfixIcon: Icon(
              Icons.arrow_drop_down_outlined,
              size: 25,
              color: darkGrey,
            ),
          ),
          /*   GestureDetector(
            onTap: (){
              if(appointmentProvider.selectedCategory==null){
                showToast(context, "Please select a category first");
              }else{
                if((appointmentProvider.services.where((element) => element.categoryId==appointmentProvider.selectedCategory?.id)).isEmpty){

                  showToast(context, "No Service found with this category");
                }
              }

            },
            child: buildDropdown<ServiceModel>(
              label: 'service'.tr(),
              hint: 'select'.tr(),
              value: appointmentProvider.selectedService,
              list: appointmentProvider.services,
              items: appointmentProvider.services.where((element) => element.categoryId==appointmentProvider.selectedCategory?.id)
                  .map((e) =>
                  DropdownMenuItem(value: e, child: Text(e.name ?? "")))
                  .toList(),
              onChanged: (value) {
                appointmentProvider.selectedStaff = null;
                appointmentProvider.selectService(value!);
              },
            ),
          ),*/
          const SizedBox(height: 25),

/*
          GestureDetector(
            onTap: (){
              if(appointmentProvider.selectedService==null){
                showToast(context, "Please select a Service first");
              }else{
                if((appointmentProvider.staffs.where((element) => element.services.any((element) => element.serviceId==appointmentProvider.selectedService?.id))).isEmpty){

                  showToast(context, "No Staff found with this Service");
                }
              }

            },
            child: buildDropdown<StaffModel>(
              label: 'staff'.tr(),
              hint: 'select'.tr(),
              value: appointmentProvider.selectedStaff,
              list: appointmentProvider.staffs,
              items: appointmentProvider.staffs.where((element) => element.services.any((element) => element.serviceId==appointmentProvider.selectedService?.id))
                  .map((e) =>
                  DropdownMenuItem(value: e, child: Text(e.name ?? "")))
                  .toList(),
              onChanged: (value) => appointmentProvider.selectStaff(value!),
            ),
          ),*/
          Text(
            'staff'.tr(),
            style: appFont(context,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: getTextColor(context),
            ),
          ),
          const SizedBox(height: 10),
          NormalTextField(
            controller: TextEditingController()
              ..text = appointmentProvider.selectedStaff != null
                  ? appointmentProvider.selectedStaff?.name ?? ""
                  : "",
            onTap: () async {
              if (appointmentProvider.selectedService == null) {
                showToast(context, "Please select a Service first");
              } else {
                if ((appointmentProvider.staffs.where((element) =>
                    element.services.any((element) =>
                        element.serviceId ==
                        appointmentProvider.selectedService?.id))).isEmpty) {
                  showToast(context, "No Staff found with this Service");
                } else {
                  StaffModel? staff =
                      await Navigator.of(context).push(CupertinoPageRoute(
                          builder: (context) => SimpleSelectStaff(
                                staffs: appointmentProvider.staffs
                                    .where((element) => element.services.any(
                                        (element) =>
                                            element.serviceId ==
                                            appointmentProvider
                                                .selectedService?.id))
                                    .toList(),
                              )));

                  if (staff != null) {
                    appointmentProvider.selectStaff(staff);
                    setState(() {});
                  }
                }
              }
            },
            readOnly: true,
            hintText: 'select'.tr(),
            postfixIcon: Icon(
              Icons.arrow_drop_down_outlined,
              size: 25,
              color: darkGrey,
            ),
          ),
          const SizedBox(height: 25),
          Text(
            'date'.tr(),
            style: appFont(context,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: getTextColor(context),
            ),
          ),
          const SizedBox(height: 10),
          NormalTextField(
            controller: TextEditingController()
              ..text = appointmentProvider.selectedDate != null
                  ? appointmentProvider.selectedDate.toString().substring(0, 10)
                  : '',
            onTap: () async {
              List<DateTime?>? results = await showCalendarDatePicker2Dialog(
                context: context,
                config: CalendarDatePicker2WithActionButtonsConfig(),
                dialogSize: const Size(325, 400),
                value: [],
                borderRadius: BorderRadius.circular(15),
              );
              if (results != null &&
                  results.isNotEmpty &&
                  results.first != null) {
                appointmentProvider.selectDate(results.first!);
              }
            },
            readOnly: true,
            hintText: 'select_date'.tr(),
            prefixIcon: const Icon(Icons.calendar_month, color: Colors.black),
          ),
          SizedBox(
            height: 25,
          ),
          buildDropdown<String>(
            label: 'time'.tr(),
            hint: 'select'.tr(),
            value: appointmentProvider.selectedTime,
            list: times,
            items: times
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (value) => appointmentProvider.selectTime(value!),
          ),
          SizedBox(
            height: 25,
          ),
          Text(
            'client'.tr(),
            style: appFont(context,
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: getTextColor(context),
            ),
          ),
          const SizedBox(height: 10),
          NormalTextField(
            controller: TextEditingController()
              ..text = "${appointmentProvider.selectedCustomer != null
                      ? appointmentProvider.selectedCustomer?.firstName ?? ""
                      : ""} ${appointmentProvider.selectedCustomer != null
                      ? appointmentProvider.selectedCustomer?.lastName ?? ""
                      : ""}",
            onTap: () async {
              final customer = await showSearch<CustomerModel?>(
                context: context,
                delegate: CustomerSearchDelegate(
                  allCustomers: appointmentProvider.customers,
                  alreadySelected: [],
                  isFromAppointment: true,
                ),
              );

              if (customer != null) {
                setState(() {
                  appointmentProvider.selectCustomer(customer);
                });
              }
            },
            readOnly: true,
            hintText: 'select'.tr(),
            postfixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_drop_down_outlined,
                  size: 25,
                  color: darkGrey,
                ),
                GestureDetector(
                  onTap: () async {
                  //  var name =
                        await Navigator.of(context).push(CupertinoPageRoute(
                            builder: (context) => (AddClientScreen(
                                  isFromAppointment: true,
                                ))));

                 /*   print("44");
                    if (name != null) {
                      print(name);
                      CustomerModel? cus = appointmentProvider.customers
                          .where((element) => element.firstName == name)
                          .firstOrNull;
                      if (cus != null) appointmentProvider.selectCustomer(cus);
                    }*/

                    /*Navigator.of(widget.context).push(CupertinoPageRoute(
                        builder: (context) => AddClientScreen()));*/
                  },
                  child: Container(
                    margin: const EdgeInsets.all(4),
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: black,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
         /* buildSearchableDropdown<CustomerModel>(
            label: 'client'.tr(),
            hint: 'select'.tr(),
            value: appointmentProvider.selectedCustomer,
            list: appointmentProvider.customers,
            */
          /* items: appointmentProvider.customers
                  .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e.firstName ?? "")))
                  .toList(),*//*
            onChanged: (value) => appointmentProvider.selectCustomer(value!),
            postWidget: GestureDetector(
              onTap: () async {
                var name = await widget.pushWid(AddClientScreen(
                  isFromAppointment: true,
                ));
                if (name != null) {
                  print(name);
                  CustomerModel? cus = appointmentProvider.customers
                      .where((element) => element.firstName == name)
                      .firstOrNull;
                  if (cus != null) appointmentProvider.selectCustomer(cus);
                }

                *//*Navigator.of(widget.context).push(CupertinoPageRoute(
                    builder: (context) => AddClientScreen()));*//*
              },
              child: Container(
                  margin: EdgeInsets.only(left: 5),
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.all(Radius.circular(6)),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.add,
                      color: getCardColor(context),
                      size: 25,
                    ),
                  )),
            ),
            itemLabel: (c) {
              return c.firstName!;
            },
            onAddNewItem: () {
              widget.pushWid(AddClientScreen(
                isFromAppointment: true,
              ));
              *//* Navigator.of(context).pushReplacement(CupertinoPageRoute(
                builder: (context) => AddClientScreen()));*//*
            },
            context: context,
          ),*/
          /* SizedBox(
                height: 90,
                child: SearchableDropdown()),*/
          SizedBox(
            height: 10,
          ),
          buildDropdown<String>(
            label: 'status'.tr(),
            hint: 'select'.tr(),
            value: appointmentProvider.selectedStatus,
            list: buildStatusLabelsItems(),
            items: buildStatusDropdownItems(),
            onChanged: (value) => appointmentProvider.selectStatus(value!),
          ),
          /* SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () {},
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                      height: 25,
                      width: 25,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle, color: Colors.black26),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: getCardColor(context),
                          size: 25,
                        ),
                      )),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    "add".tr(),
                    style: appFont(context,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey),
                    textAlign: TextAlign.start,
                  )
                ],
              ),
            ),*/
          SizedBox(
            height: 25,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "note".tr(),
              style: appFont(context,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: getTextColor(context)),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          SizedBox(
            child: NormalTextField(
              controller: appointmentProvider.notesController,
              hintText: 'addShortDescription'.tr(),
              maxLines: 5,
              maxLength: 1000,
            ),
          ),
          SizedBox(
            height: 25,
          ),
        ],
      ),
    );
  }
}
