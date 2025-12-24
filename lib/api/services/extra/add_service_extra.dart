
import 'dart:convert';
import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


Future<bool?> addServiceExtraApi({required Map<String,String> serviceExtraMap, File? imageFile}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/serviceExtras/add'));
  request.fields.addAll(serviceExtraMap);
  request.headers.addAll(headers);
  if(imageFile!=null){
    // print(imageFile.path);
    request.files.add(http.MultipartFile.fromBytes("image", await compressImage(imageFile),filename: imageFile.path.split("/").last));

  }

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="ServiceExtra entry created successfully") {
      return true;
    }else{
      return false;
    }
  }
  else {
    return null;
  }

}