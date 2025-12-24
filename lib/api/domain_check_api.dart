
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;


Future<bool?> checkDomain({required String domain}) async {


  var request = http.MultipartRequest('GET', Uri.parse('$baseUrl/check-domain-availability/$domain'));


  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    return resp['domain_available'];

  }
  else {
    return null;
  }

}