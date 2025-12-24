import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/appointment_extra_model.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/appointment_price_model.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:flutter/material.dart';
import 'package:bookinzy/api/customers/get_customers_api.dart';
import 'package:bookinzy/api/location/getlocations.dart';
import 'package:bookinzy/api/services/categories/get_categories.dart';
import 'package:bookinzy/api/services/get_services.dart';
import 'package:bookinzy/api/staff/get_staff_api.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';

class AppointmentProvider extends ChangeNotifier {
  // States
  LocationModel? selectedLocation;
  CustomerModel? selectedCustomer;
  ServiceCategoryModel? selectedCategory;
  ServiceModel? selectedService;
  StaffModel? selectedStaff;


  DateTime? selectedDate;
  String? selectedTime;
  String selectedStatus = "Approved";


  String paymentId= "0";
  int weight = 1;
  String paymentMethod = 'local';
  String paymentStatus = 'unpaid';
  String? paidAmount;
  String recurringId = '1';
  String locale = "en_GB";
  String clientTimezone = 'us';

  List<LocationModel> locations = [];
  List<StaffModel> staffs = [];
  List<ServiceCategoryModel> categories = [];
  List<ServiceModel> services = [];
  List<CustomerModel> customers = [];

  List<ServiceExtraModel>? _serviceExtras;

  List<ServiceExtraModel>? get serviceExtras => _serviceExtras;

  set serviceExtras(List<ServiceExtraModel>? value) {
    _serviceExtras = value;
    notifyListeners();
  }

  List<AppointmentExtraModel>? _appointmentExtras;

  List<AppointmentExtraModel>? get appointmentExtras => _appointmentExtras;

  set appointmentExtras(List<AppointmentExtraModel>? value) {
    _appointmentExtras = value;
    notifyListeners();

  }

  List<AppointmentPriceModel>? _appointmentPrices;

  List<AppointmentPriceModel>? get appointmentPrices => _appointmentPrices;

  set appointmentPrices(List<AppointmentPriceModel>? value) {
    _appointmentPrices = value;
    notifyListeners();
  } // Data Fetchers


  Future<void> fetchCustomers() async {
    //if (customers.isEmpty) {
      customers = (await getCustomersApi()) ?? [];
      notifyListeners();
   // }
  }

  Future<void> fetchServices() async {
    if ( services.isEmpty) {
      services = (await getServiceApi()) ?? [];
    }
    notifyListeners();
  }
  Future<void> fetchCategories() async {

    if (categories.isEmpty) {
      categories = (await getCategoriesApi()) ?? [];
    }
    notifyListeners();
  }

  Future<void> fetchStaffs() async {
    if (staffs.isEmpty) {
      staffs = (await getStaffApi()) ?? [];
      notifyListeners();
    }
  }

  Future<void> fetchLocations() async {
    if (locations.isEmpty) {
      locations = (await getLocationsApi()) ?? [];
      notifyListeners();
    }
  }

  /* Future<void> fetchCustomers() async {
    customers = (await getCustomersApi())??[];
    notifyListeners();
  }

  Future<void> fetchServices() async {
    categories = (await getCategoriesApi())??[];
    services = (await getServiceApi())??[];
    notifyListeners();
  }

  Future<void> fetchStaffs() async {
    staffs = (await getStaffApi())??[];
    notifyListeners();
  }

  Future<void> fetchLocations() async {
    locations = (await getLocationsApi())??[];
    notifyListeners();
  }*/

  // Initialize all data
  Future<void> initializeData(AppointmentModel? appointmentModel) async {
    await Future.wait([
      fetchCustomers(),
      fetchServices(),
      fetchStaffs(),
      fetchLocations(),
      fetchCategories(),
    ]);
    resetSelections();

    if(appointmentModel!=null){
      if(locations.isNotEmpty){
        selectedLocation = locations.where((element) => element.id==appointmentModel.locationId).toList().firstOrNull;
      }
      if(staffs.isNotEmpty){
        selectedStaff = staffs.where((element) => element.id==appointmentModel.staffId).toList().firstOrNull;
      }
      if(services.isNotEmpty){
        selectedService = services.where((element) => element.id==appointmentModel.serviceId).toList().firstOrNull;

      }
      if(customers.isNotEmpty){
        selectedCustomer = customers.where((element) => element.id==appointmentModel.customerId).toList().firstOrNull;
      }
      if(categories.isNotEmpty){
        selectedCategory = categories.where((element) => element.id==selectedService?.categoryId).toList().firstOrNull;
      }
      if(appointmentModel.startsAt!=null){
        selectedDate = formatSecondsToDateTime(appointmentModel.startsAt!);
        selectedTime = convertDateTimeToClosestTimeSlot(selectedDate!);
      }
      if(appointmentModel.status!=null){
        selectedStatus = toCamelCase(appointmentModel.status!);

      }
      if(appointmentModel.note!=null){
        notesController.text = appointmentModel.note!;

      }

      if(appointmentModel.paymentId!=null){
        paymentId = appointmentModel.paymentId!;

      }
      if(appointmentModel.weight!=null){
        weight = appointmentModel.weight!;

      }
      if(appointmentModel.paymentMethod!=null){
        paymentMethod = appointmentModel.paymentMethod!;

      }
      if(appointmentModel.paymentStatus!=null){
        paymentStatus = appointmentModel.paymentStatus!;

      }
      if(appointmentModel.paidAmount!=null){
        paidAmount = appointmentModel.paidAmount!;

      }
      if(appointmentModel.recurringId!=null){
        recurringId = appointmentModel.recurringId!;

      }
      if(appointmentModel.locale!=null){
        locale = appointmentModel.locale!;

      }
      if(appointmentModel.clientTimezone!=null){
        clientTimezone = appointmentModel.clientTimezone!;

      }


    }

    notifyListeners();
  }

  // Selection Functions
  void selectLocation(LocationModel location) {
    selectedLocation = location;
    notifyListeners(); // Notify listeners that a selection was made
  }

  void selectCustomer(CustomerModel customer) {
    selectedCustomer = customer;
    notifyListeners(); // Notify listeners that a selection was made
  }

  void selectCategory(ServiceCategoryModel category) {
    selectedCategory = category;
    notifyListeners(); // Notify listeners that a selection was made
  }

  void selectService(ServiceModel service) {
    selectedService = service;
    notifyListeners(); // Notify listeners that a selection was made
  }

  void selectStaff(StaffModel staff) {
    selectedStaff = staff;
    notifyListeners(); // Notify listeners that a selection was made
  }
  void selectDate(DateTime date) {
    selectedDate = date;
    notifyListeners(); // Notify listeners that a selection was made
  }
  void selectTime(String times) {
    selectedTime = times;
    notifyListeners(); // Notify listeners that a selection was made
  }
  void selectStatus(String status) {
    selectedStatus = status;
    notifyListeners(); // Notify listeners that a selection was made
  }

  // Optionally, you can reset selections if needed
  void resetSelections() {
    selectedLocation = null;
    selectedCustomer = null;
    selectedCategory = null;
    selectedService = null;
    selectedStaff = null;
    selectedDate = null;
    selectedTime = null;
    selectedStatus = "Approved";
    notesController.text = "";
    //notifyListeners();
  }

  final TextEditingController notesController = TextEditingController();

  // Dispose controllers when no longer needed
  void disposeControllers() {
    notesController.dispose();
  }

  // Method to update the notes if needed
  String get notes => notesController.text;

  void updateNotes(String value) {
    notesController.text = value;
    notifyListeners();
  }
}
