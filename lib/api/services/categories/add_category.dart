
import 'dart:convert';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


Future<bool?> addCategoryApi({required String name, ServiceCategoryModel? parent}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? token =prefs.getString("token");

  var headers = {
    'Authorization': 'Bearer $token'
  };
  var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/serviceCategories/add'));
  request.fields.addAll({
    'name': name,
    'parent_id':parent?.id?.toString()??"0"
  });


  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();

  if (response.statusCode == 200) {

    Map<String, dynamic> resp = json.decode(await response.stream.bytesToString());

    print(resp.toString());
    if(resp['message']=="Category created successfully") {
      return true;
    }else{
      return false;
    }
  }
  else {
    return null;
  }

}