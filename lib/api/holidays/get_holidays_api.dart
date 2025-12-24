

import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/holidays_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<List<HolidayModel>?> getHolidaysApi(/*String? serviceId,String? staffId,String timesheet*/int staffId) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.Request('GET', Uri.parse('$baseUrl/getHolidays'));

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="success") {

      List map = (resp['data'] as List).where((element) => element['staff_id']==staffId).toList();
      
      return map.map((e) => HolidayModel.fromJson(e)).toList();
    }else{
      return [];
    }
  }
  else {
    return null;
  }

}