

import 'dart:convert';

MyLanguage myLanguageFromJson(String str) => MyLanguage.fromJson(json.decode(str));

String myLanguageToJson(MyLanguage data) => json.encode(data.toJson());

class MyLanguage {
  MyLanguage({
    required this.code,
    required this.name,
    required this.code2,
    required this.icon,
  });

  String code;
  String name;
  String code2;
  String icon;

  factory MyLanguage.fromJson(Map<String, dynamic> json) => MyLanguage(
    code: json["code"],
    name: json["name"],
    code2: json["code2"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "code": code,
    "name": name,
    "code2": code2,
    "icon": icon,
  };
}

