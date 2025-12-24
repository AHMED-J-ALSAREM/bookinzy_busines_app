import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:currency_picker/currency_picker.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CurrencySelectionScreen extends StatefulWidget {
  OnBoardingRequestModel data;

  CurrencySelectionScreen({super.key, required this.data});

  @override
  _CurrencySelectionScreenState createState() =>
      _CurrencySelectionScreenState();
}

class _CurrencySelectionScreenState extends State<CurrencySelectionScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();


  String selectedCountry = "SAR , Saudi Riyal";
  String selectedCurrency = "SAR";

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
          ),
          Align(
            alignment: AlignmentDirectional(1.00, 0.00),
            child: LogoutButton(),
          ),
          Row(
            children: [
              Expanded(
                  flex: 6,
                  child: Divider(
                    color: primaryColor,
                    thickness: 2,
                  )),
              Expanded(flex: 3, child: Divider()),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "accountSetup".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'preferredCurrencyText'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    GestureDetector(
                      onTap: () async {
                        showCurrencyPicker(
                            context: context,
                            theme: CurrencyPickerThemeData(
                              flagSize: 25,
                              titleTextStyle: TextStyle(fontSize: 17),
                              subtitleTextStyle: TextStyle(
                                  fontSize: 15,
                                  color: Theme.of(context).hintColor),
                              bottomSheetHeight:
                                  MediaQuery.of(context).size.height / 2,
                              //Optional. Styles the search field.
                              inputDecoration: InputDecoration(
                                labelText: "search".tr(),
                                hintText: "searchHint".tr(),
                                prefixIcon: const Icon(Icons.search),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: const Color(0xFF8C98A8)
                                        .withOpacity(0.2),
                                  ),
                                ),
                              ),
                            ),
                            currencyFilter: [
                              'LYD',
                              'EUR',
                              'GBP',
                              'DZD',
                              'AUD',
                              'BHD',
                              'CAD',
                              'EGP',
                              'IQD',
                              'JOD'
                                'KWD',
                              'LYD',
                              'MAD',
                              'QAR',
                              'OMR',
                              'SAR',
                              'TND',
                              'TRY',
                              'AED',
                            ],
                            onSelect: (Currency currency) {
                              setState(() {
                                selectedCountry =
                                    "${currency.code}, ${currency.name}";
                                selectedCurrency = currency.code;
                              });
                            });
                      },
                      child: Container(
                          height: 50,
                          padding: EdgeInsets.only(left: 10),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6)),
                              border: Border.all(
                                color: primaryColor,
                                width: 0.6,
                              ),
                              color: Colors.white),
                          child: Row(
                            children: [
                              Text(
                                selectedCountry,
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                    color: getTextColor(context)),
                              ),
                              Icon(Icons.arrow_drop_down)
                            ],
                          )

                          /*DropdownButton<String>(
                          items: [
                            DropdownMenuItem(
                              child: Text("SAR , Saudi Riyal"),
                              value: "SAR , Saudi Riyal",
                            )
                          ],
                          isExpanded: true,
                          value: "SAR , Saudi Riyal",

                          underline: SizedBox.shrink(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                          onChanged: (String? value) {},
                        ),*/
                          ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'preferredCurrencyInfo'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Divider(),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: TextButton(
              onPressed: () async {

                OnBoardingRequestModel obr = widget.data;
                obr.currency=selectedCurrency;

                checkOnboarding(obr, context);

              },
              style: TextButton.styleFrom(
                elevation: 5,
              ),
              child: Text('nextStep'.tr(), style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
      );
  }
}
