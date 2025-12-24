

import 'dart:convert';
import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> addCustomerApi(Map<String,String> data, File? imageFile) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  print(token);
  print(data);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/customers/add'));
  request.fields.addAll(data);
  if(imageFile!=null){
   // print(imageFile.path);
    request.files.add(http.MultipartFile.fromBytes("profile_image", await compressImage(imageFile),filename: imageFile.path.split("/").last));

  }
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    if(resp['message']=="Customer entry created successfully") {

      print(resp['data']);
      return true;
    }else{

      print(resp);
      return null;
    }
  }
  else {
    print(response.reasonPhrase);
    return null;
  }

}