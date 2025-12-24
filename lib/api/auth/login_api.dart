
import 'dart:convert';

import 'package:http/http.dart' as http;


Future<Map<String, dynamic>?> loginApi({required String email,required String password}) async {

  var request = http.MultipartRequest('POST', Uri.parse('https://dev.idara.beta.bookinzy.com/api/login'));
  request.fields.addAll({
    'email': email,
    'password': password
  });


  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp);
    return resp;

  }
  else {
    return null;
  }

}