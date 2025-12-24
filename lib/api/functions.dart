import 'package:bookinzy/api/auth/login_api.dart';
import 'package:bookinzy/api/auth/login_response.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> loginAgain(context) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  String? email = prefs.getString("email");
  String? password = prefs.getString("password");

  Map<String, dynamic>? resp =
      await loginApi(email: email!, password: password!);

  {
    if (resp == null) {
      Fluttertoast.showToast(msg: "Error");

      return false;
    }
    if (resp["message"] == "Record does not exist") {
      Fluttertoast.showToast(msg: "Error");
      return false;
    } else {
      LoginResponse loginResponse = LoginResponse.fromJson(resp);
      print(loginResponse.toJson());

      if (loginResponse.token == null) {
        Fluttertoast.showToast(msg: "Error");
        return false;
      }

      Provider.of<UserProvider>(context, listen: false)
          .setUser(loginResponse.user!);
      Provider.of<UserProvider>(context, listen: false)
          .setToken(loginResponse.token!);


      return true;
    }
  }
}
