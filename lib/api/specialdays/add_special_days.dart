

import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> addSpecialDay(String? serviceId,String? staffId,String timesheet,String date) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
 // log("this "+timesheet);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/specialdays/add'));
  request.fields.addAll({
    'timesheet': timesheet,
    'date':date
  });

  if(serviceId!=null){
    request.fields.addAll({
      'service_id': serviceId,
    });
  }
  if(staffId!=null){
    request.fields.addAll({
      'staff_id': staffId,
    });
  }

  print({
    'service_id': serviceId??"",
    'staff_id': staffId??"",
    'timesheet': timesheet,
    'date':date
  }.toString());
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    if(resp['message']=="specialdays entry created successfully") {
      print("HELLL $resp");
      return true;
    }else{
      print(resp.toString());
      return false;
    }
  }
  else {
    print(response.reasonPhrase??"null");

  return null;
  }

}