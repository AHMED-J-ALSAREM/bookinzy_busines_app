

import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/timesheet_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<List<TimesheetModel>?> getTimesheet(/*String? serviceId,String? staffId,String timesheet*/) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  //log("THAT $timesheet");
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.Request('GET', Uri.parse('$baseUrl/getTimesheet'));

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="success") {
      // print("TREUE");
      return (resp['data'] as List).map((e) => TimesheetModel.fromJson(e)).toList();
    }else{
      return [];
    }
  }
  else {
    return null;
  }

}