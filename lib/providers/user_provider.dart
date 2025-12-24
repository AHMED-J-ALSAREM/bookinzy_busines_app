import 'package:bookinzy/api/auth/login_response.dart';
import 'package:bookinzy/models/user_model.dart';
import 'package:flutter/cupertino.dart';

class UserProvider extends ChangeNotifier {
  BUser? _user;
  String? _token;
  LoginResponse? _loginResponse;


  void setLoginResponse(LoginResponse value) {
    _loginResponse = value;
  }

  LoginResponse? get loginResponse => _loginResponse;
  String? get token => _token;

  BUser? get user {
    return _user;
  }

  void setToken(String value) {
    _token = value;
    notifyListeners();
  }

  void setUser(BUser user) {

    _user = user;

    notifyListeners();
  }

  void clearUser() {
    _user = null;
    _token = null;

    notifyListeners();
  }

  void updateUser(Map<String, String> map,String? token) {
    _user = BUser.fromJson(map);
    if(token!=null){

      _token = token;
    }

    notifyListeners();
  }
}
