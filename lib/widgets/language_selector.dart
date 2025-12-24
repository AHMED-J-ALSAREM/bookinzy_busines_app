import 'package:bookinzy/models/my_language.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 30,horizontal: 10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
                alignment: Alignment.center,
                child: Text("selectYourLanguage".tr(),style: TextStyle(fontSize: 20),)),

            SizedBox(height: 20,),
            ...languages.map((e) => GestureDetector(
              onTap: (){
                context.setLocale(Locale(e.code, e.code2));
                Navigator.of(context).pop();
              },
              child: Container(
                margin: EdgeInsets.all(5),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  Image.asset(e.icon,width: 25,height: 25,),
                    SizedBox(width: 15,),
                    Text(e.name,style: TextStyle(fontSize: 18),)
                ],),
              ),
            ))

          ],
        ),
      ),
    );
  }
}

List<MyLanguage> languages = [
  MyLanguage(code: 'en', name: "English", code2: "US", icon: "assets/images/us.png"),
  MyLanguage(code: 'ar', name: "عربي", code2: "SA", icon: "assets/images/sa.png")
];