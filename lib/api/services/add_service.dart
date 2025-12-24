
import 'dart:convert';
import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


Future<String?> addServiceApi({required Map<String,String> serviceMap, File? imageFile}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/service/add'));
  request.fields.addAll(serviceMap);
  if(imageFile!=null){
    // print(imageFile.path);
    request.files.add(http.MultipartFile.fromBytes("image", await compressImage(imageFile),filename: imageFile.path.split("/").last));

  }

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="Service entry created successfully") {
      return resp['data']["id"].toString();
    }else{
      return null;
    }
  }
  else {

    print(response.reasonPhrase.toString());
    return null;
  }

}