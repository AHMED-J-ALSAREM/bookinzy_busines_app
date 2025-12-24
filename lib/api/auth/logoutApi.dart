import 'package:bookinzy/auth/login_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> logout(BuildContext context) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  prefs.remove('email');
  prefs.remove('password');
  prefs.remove('noAddress');

  Navigator.of(context).pushAndRemoveUntil(CupertinoPageRoute(
      builder: (context) => LoginScreen()),(route) => false,);
}