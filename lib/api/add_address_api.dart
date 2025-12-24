
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;


Future<bool> addAddressApi({required String long,required String lat,required String address,required String token}) async {

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/add-address'));
  request.fields.addAll({
    'latitude': lat,
    'longitude': long,
    'address': address
  });


  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    return true;

  }
  else {
    return false;
  }

}