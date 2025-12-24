

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<String?> onBoardingApi({required Map<String,String> map}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  print(token);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('https://dev.idara.beta.bookinzy.com/api/onboarded-steps'));
  request.fields.addAll(map);

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    if(resp['message']=="Onboarding is complete.") {
      return null;
    }else{
      return resp['message'];
    }
  }
  else {
    return "Server Error";
  }

}