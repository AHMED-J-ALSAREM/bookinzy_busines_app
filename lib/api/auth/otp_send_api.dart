
import 'dart:convert';

import 'package:http/http.dart' as http;


Future<Map<String, dynamic>?> otpSendApi({required String phone}) async {

  var request = http.MultipartRequest('POST', Uri.parse('https://dev.idara.beta.bookinzy.com/api/send-otp'));
  request.fields.addAll({
    'phone_number': phone
  });


  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    return resp;

  }
  else {
    return null;
  }

}