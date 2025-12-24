

import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:flutter/cupertino.dart';

Future<CountryCode?> selectCountryCode(BuildContext context){
  return FlCountryCodePicker(
    filteredCountries: [
      "DZ",
      "BH",
      "EG",
      "IQ",
      "JO",
      "KW",
      "LB",
      "LY",
      "MA",
      "OM",
      "PK",
      "QA",
      "SA",
      "TN",
      "TR",
      "AE",
      "GB",
      "US",
      "YE",
    ],
    title: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        'selectCountryCode'.tr(),
        style: TextStyle(fontFamily: "ReadexPro",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDarkBlue),
      ),
    ),
  ).showPicker(context: context);
}