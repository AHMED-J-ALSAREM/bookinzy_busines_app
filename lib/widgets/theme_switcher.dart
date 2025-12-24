import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/providers/theme_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeSwitcher extends StatelessWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return GestureDetector(
      onTap: () {
        showCupertinoModalPopup(
          context: context,
          builder: (BuildContext context) {
            return CupertinoActionSheet(
              title: Text(
                'selectTheme'.tr(),
                style: appFont(context,
                    color: primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w700),
              ),
              actions: <Widget>[
                CupertinoActionSheetAction(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.brightness_auto, color: getIconColor(context)),
                      SizedBox(width: 10),
                      Text(
                        'systemTheme'.tr(),
                        style: appFont(context,
                            color: getTextColor(context),
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  onPressed: () {
                    themeProvider.setThemeMode(ThemeMode.system);
                    Navigator.pop(context);
                  },
                ),
                CupertinoActionSheetAction(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.light_mode, color: getIconColor(context)),
                      SizedBox(width: 10),
                      Text(
                        'lightMode'.tr(),
                        style: appFont(context,
                            color: getTextColor(context),
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  onPressed: () {
                    themeProvider.setThemeMode(ThemeMode.light);
                    Navigator.pop(context);
                  },
                ),
                CupertinoActionSheetAction(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.dark_mode, color: getIconColor(context)),
                      SizedBox(width: 10),
                      Text(
                        'darkMode'.tr(),
                        style: appFont(context,
                            color: getTextColor(context),
                            fontSize: 16,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  onPressed: () {
                    themeProvider.setThemeMode(ThemeMode.dark);
                    Navigator.pop(context);
                  },
                ),
              ],
              cancelButton: CupertinoActionSheetAction(
                isDefaultAction: true,
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'close'.tr(),
                  style: appFont(context,
                      color: getTextColor(context),
                      fontSize: 18,
                      fontWeight: FontWeight.w600),
                ),
              ),
            );
          },
        );
      },
      child: Container(
        margin: const EdgeInsets.only(
            left: 20.0, right: 20.0, top: 2.0, bottom: 2),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Icon(
                themeProvider.themeMode == ThemeMode.system
                    ? Icons.brightness_auto
                    : themeProvider.themeMode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                color: getIconColor(context),
                size: 25,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Text(
                'theme'.tr(),
                style: appFont(context,
                    fontSize: 17,
                    fontWeight: FontWeight.w400,
                    color: getTextColor(context)),
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: Colors.grey,
              size: 20,
            )
          ],
        ),
      ),
    );
  }
}

