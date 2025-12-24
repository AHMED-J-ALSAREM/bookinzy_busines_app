import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/language_selector.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class LanguageButton extends StatefulWidget {
  const LanguageButton({super.key});

  @override
  State<LanguageButton> createState() => _LanguageButtonState();
}

class _LanguageButtonState extends State<LanguageButton> {
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: () {
        showDialog(
            context: context,
            builder: (context) {
              return LanguageSelector();
            });
      },
      child: Container(
        child: Row(
          children: [
            Image.asset( languages.firstWhere((element) => element.code==context.locale.languageCode).icon,width: 25,height: 25,),
            SizedBox(width: 10,),
            Text(
              languages.firstWhere((element) => element.code==context.locale.languageCode).name,
              style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
