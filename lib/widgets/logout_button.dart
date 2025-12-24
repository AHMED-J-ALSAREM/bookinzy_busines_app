import 'package:bookinzy/api/auth/logoutApi.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logout(context);
      },
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Text(
          'logout'.tr(),
          style: TextStyle(fontFamily: "ReadexPro",
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: primaryColor),
        ),
      ),
    );
  }
}
