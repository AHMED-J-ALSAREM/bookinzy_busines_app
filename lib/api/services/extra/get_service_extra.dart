
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


Future<List<ServiceExtraModel>?> getServiceExtraApi(int serviceId) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('GET', Uri.parse('$baseUrl/getServiceExtras?service_id=$serviceId'));



  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  print(serviceId);
  print(response.reasonPhrase);
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="success") {
      return (resp['data'] as List).map((e) => ServiceExtraModel.fromJson(e)).toList();
    }else{
      return [];
    }
  }
  else {
    return null;
  }

}