import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/payment_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<PaymentApiResponse?> getPaymentsApi({
  required int? dateFrom,
  required int? dateTo,
  required int? serviceId,
  required int? customerId,
  required int? staffId,
  required String? paymentStatus,
  required String? paymentMethod,
  required String? appointmentStatus,
  required String? sort,
  required String? sortColumn,
  required String? page,
}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  String? token = prefs.getString("token");

  final headers = {
    'Authorization': 'Bearer $token',
    'Accept': 'application/json',
  };

  final Map<String, String> queryParams = {};

  if (dateFrom != null) queryParams['starts_at'] = dateFrom.toString();
  if (dateTo != null) queryParams['ends_at'] = dateTo.toString();
  if (serviceId != null) queryParams['service_id'] = serviceId.toString();
  if (customerId != null) queryParams['customer_id'] = customerId.toString();
  if (staffId != null) queryParams['staff_id'] = staffId.toString();
  if (paymentStatus != null) queryParams['payment_status'] = paymentStatus;
  if (paymentMethod != null) queryParams['payment_method'] = paymentMethod;
  if (appointmentStatus != null) queryParams['status'] = appointmentStatus;
  if (sort != null) queryParams['sort'] = sort;
  if (sortColumn != null) queryParams['sort_column'] = sortColumn;
  if (page != null) queryParams['page'] = page;
 // queryParams["starts_at"] = "1738563840";
//  queryParams["ends_at"] = "1738908000";

  final uri = Uri.parse('$baseUrl/appointment_prices_with_appointment')
      .replace(queryParameters: queryParams);

  final response = await http.get(uri, headers: headers);

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    print(data["meta"]);

    return PaymentApiResponse(
      payments: (data['data'] as List)
          .map((item) => PaymentModel.fromJson(item))
          .toList(),
      lastPage: data['meta']['last_page'],
      total: data['meta']['total'],
      totalAmount: data['meta']['total_amount'],
      paidAmount: data['meta']['paid_amount'],
      dueAmount: data['meta']['due_amount'],
      paymentMethods: (data['meta']['payment_methods'] as Map<String, dynamic>)
          .entries
          .map((entry) =>
          PaymentMethod(name: entry.key, count: entry.value as int))
          .toList(),
        today: data['meta']['today'],
        yesterday: data['meta']['yesterday'],
        tomorrow: data['meta']['tomorrow'],
        this_month: data['meta']['this_month'],
        this_year: data['meta']['this_year'],
        lifetime_count: data['meta']['lifetime_count'],

    );
  } else {
    print("Error: ${response.statusCode}");
    return null;
  }
}

class PaymentApiResponse {
  List<PaymentModel> payments;
  int lastPage;
  int total;
  String totalAmount;
  String paidAmount;
  String dueAmount;
  List<PaymentMethod> paymentMethods;
  int? today;
  int? yesterday;
  int? tomorrow;
  int? this_month;
  int? this_year;
  int? lifetime_count;

  PaymentApiResponse(
      {required this.payments, required this.lastPage, required this.total, required this.totalAmount, required this.paidAmount, required this.dueAmount,required this.paymentMethods, this.today,this.tomorrow,this.yesterday,this.this_month,this.this_year,this.lifetime_count});
}
class PaymentMethod {
  final String name;
  final int count;

  PaymentMethod({required this.name, required this.count});

  // Factory method to create PaymentMethod from JSON
  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      name: json['name'] ?? '',
      count: json['count'] ?? 0,
    );
  }

  // Method to convert the PaymentMethod object to JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'count': count,
    };
  }
}