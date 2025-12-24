import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> updateAppointmentPricesApi(Map<String,String> data,String appointmentPriceId) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  print(token);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/appointmentPrices/update/$appointmentPriceId'));
  request.fields.addAll(data);
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    print(response.toString());
    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());
    print(resp);

    if(resp['message']=="Record updated") {
      return true;
    }else{
      return false;
    }
  }
  else {
    return null;
  }

}