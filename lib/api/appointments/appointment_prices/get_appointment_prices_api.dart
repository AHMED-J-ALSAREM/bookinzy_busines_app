

import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/appointment_price_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<List<AppointmentPriceModel>?> getAppointmentPricesApi(
    {required int appointmentId}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  print(token);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.Request('GET', Uri.parse('$baseUrl/getAppointmentPrices?appointment_id=$appointmentId'));

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());


    if(resp['message']=="success") {
      return (resp['data'] as List).map((e) => AppointmentPriceModel.fromJson(e)).toList();
    }else{
      return [];
    }
  }
  else {
    return null;
  }

}