
import 'dart:convert';

import 'package:http/http.dart' as http;


Future<Map<String, dynamic>?> otpValidateApi({required String phone,required String code}) async {

  var request = http.MultipartRequest('POST', Uri.parse('https://dev.idara.beta.bookinzy.com/api/validate-otp'));
  request.fields.addAll({
    'phone_number': phone,
    'otp': code
  });


  http.StreamedResponse response = await request.send();


  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    return resp;

  } else {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    return resp;
  }

}