

import 'dart:convert';
import 'dart:developer';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> updateTimesheetApi(int? timesheetId,String timesheet) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  log("THAT $timesheet");
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/timesheet/update/$timesheetId'));
  request.fields.addAll({
    'timesheet': timesheet
  });

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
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