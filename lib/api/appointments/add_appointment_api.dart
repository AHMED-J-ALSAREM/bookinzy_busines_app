

import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> addAppointmentApi(Map<String,dynamic> data) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/appointmnets/add'));
  request.fields.addAll(data.map((key, value) => MapEntry(key, value.toString())));

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="Appointment entry created successfully") {

      return true;
    }else{
      return null;
    }
  }
  else {

    print(response.reasonPhrase??"No Reason");
    return null;
  }

}