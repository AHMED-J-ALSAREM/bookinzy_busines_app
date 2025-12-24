

import 'dart:convert';
import 'dart:developer';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> addTimesheet(String? serviceId,String? staffId,String timesheet) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  log("THAT $timesheet");
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/timesheet/add'));
  request.fields.addAll({
    'timesheet': timesheet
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

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    if(resp['message']=="Timesheet entry created successfully") {
      print("HELLL $resp");
      return true;
    }else{
      print(resp.toString());
      return false;
    }
  }
  else {
    return null;
  }

}