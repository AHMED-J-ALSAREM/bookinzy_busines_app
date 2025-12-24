import 'package:bookinzy/api/get_payments_api.dart';
import 'package:flutter/material.dart';
import 'package:bookinzy/models/payment_model.dart';

class PaymentProvider with ChangeNotifier {
  List<PaymentModel> _payments = [];
  List<PaymentModel> get payments => _payments;

  int _currentPage = 1;
  int _lastPage = 1;
  int _total = 0;
  String _totalAmount = "0";
  String _paidAmount = "0";
  String _dueAmount = "0";
  bool _isLoading = false;
  bool _isInitialLoading = true;
  List<PaymentMethod> _paymentMethods = [];


  int? today;
  int? yesterday;
  int? tomorrow;
  int? this_month;
  int? this_year;
  int? lifetime_count;

  String get totalAmount => _totalAmount;
  String get paidAmount => _paidAmount;
  String get dueAmount => _dueAmount;
  bool get isLoading => _isLoading;
  bool get isInitialLoading => _isInitialLoading;
  int get total => _total;
  List<PaymentMethod> get paymentMethods =>_paymentMethods;

  // Filters
  int? dateFrom;
  int? dateTo;
  int? serviceId;
  int? customerId;
  int? staffId;
  String? paymentStatus;
  String? appointmentStatus;
  String? sort;
  String? sortColumn;
  String? paymentMethod;

  Future<void> fetchPayments({bool loadMore = false}) async {
    if (_isLoading || (_currentPage > _lastPage && loadMore)) return;

    _isLoading = true;
    if (!loadMore) _isInitialLoading = true;
    notifyListeners();

    final page = loadMore ? _currentPage + 1 : 1;

    final result = await getPaymentsApi(
      dateFrom: dateFrom,
      dateTo: dateTo,
      serviceId: serviceId,
      customerId: customerId,
      staffId: staffId,
      paymentStatus: paymentStatus,
      paymentMethod:paymentMethod,
      appointmentStatus: appointmentStatus,
      sort: sort,
      sortColumn: sortColumn,
      page: page.toString(),
    );

    if (result != null) {
      if (loadMore) {
        _payments.addAll(result.payments);
        _currentPage++;
      } else {
        _payments = result.payments;
        _currentPage = 1;
      }

      _lastPage = result.lastPage;
      _total = result.total;
      _totalAmount = result.totalAmount;
      _paidAmount = result.paidAmount;
      _dueAmount = result.dueAmount;
      _paymentMethods = result.paymentMethods;

       today = result.today;
       yesterday = result.yesterday;
      tomorrow = result.tomorrow;
      this_month = result.this_month;
      this_year = result.this_year;
      lifetime_count = result.lifetime_count;
    }

    _isLoading = false;
    _isInitialLoading = false;
    notifyListeners();
  }

  void resetFilters({
    int? from,
    int? to,
    int? service,
    int? customer,
    int? staff,
    String? pStatus,
    String? aStatus,
    String? s,
    String? sColumn, String? aPaymentMethod,
  }) {
    dateFrom = from;
    dateTo = to;
    serviceId = service;
    customerId = customer;
    staffId = staff;
    paymentStatus = pStatus;
    appointmentStatus = aStatus;
    paymentMethod =aPaymentMethod;
    sort = s;
    sortColumn = sColumn;

    _currentPage = 1;
    _lastPage = 1;
    _payments = [];
    fetchPayments(); // refetch with new filters
  }

  void reset() {
    _payments = [];
    _currentPage = 1;
    _lastPage = 1;
    _total = 0;
    notifyListeners();
  }

}
