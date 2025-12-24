
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;


Future<Map<String, dynamic>?> checkEmail({required String email}) async {

  var headers = {
    'Authorization': 'Bearer \$2a\$08\$0f6yA8JM4D/a2UFxda/oIOo.OYoHO6N1tUMuo6urbkkL4A/tDjNqe'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/email_exist'));
  request.fields.addAll({
    'email': email
  });

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

   // print(resp);
    return resp;

  }
  else {
   return null;
  }

}