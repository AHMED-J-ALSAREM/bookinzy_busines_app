import 'dart:convert';
import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

Future<bool?> updateStaffApi(Map<String,String> data, File? imageFile,String staffId) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");
  print(token);
  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/staff/update/$staffId'));
  request.fields.addAll(data);

  print(data.toString());
  if(imageFile!=null){
       request.files.add(http.MultipartFile.fromBytes("image", await compressImage(imageFile),filename: imageFile.path.split("/").last));

  }
  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  if (response.statusCode == 200) {

    print(response.toString());
    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());
    print(resp);

    if(resp['message']=="Record updated") {
      return true;
    }else{
      print(resp.toString());
      return false;
    }
  }
  else {
    //print(response.);
    return null;
  }

}