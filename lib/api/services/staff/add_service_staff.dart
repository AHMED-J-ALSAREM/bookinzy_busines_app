
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


Future<bool?> addServiceStaffApi({required Map<String,String> serviceStaffMap}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  print(serviceStaffMap.toString());
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/serviceStaff/add'));
  request.fields.addAll(serviceStaffMap);


  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="serviceStaff entry created successfully") {
      return true;
    }else{
      return false;
    }
  }
  else {

    print(response.reasonPhrase.toString());
    return null;
  }

}