import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/map_screen.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SetLocationScreen extends StatefulWidget {
  OnBoardingRequestModel data;
  SetLocationScreen({super.key, required this.data});

  @override
  _SetLocationScreenState createState() => _SetLocationScreenState();
}

class _SetLocationScreenState extends State<SetLocationScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController locationController = TextEditingController();
  Map<String,dynamic>? values;
  bool checkboxValue = true;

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
                  flex: 5,
                  child: Divider(color: primaryColor,thickness: 2,)),
              Expanded(
                  flex: 4,
                  child: Divider()),
            ],
          ),
          SizedBox(height: 10,),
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
                    SizedBox(height: 10,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(

                        "setYourLocation".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(height: 10,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'setLocationText'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "whereBusinessLocation".tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(height: 5,),
                    SizedBox(
                      height: 50,
                      child: TextFormField(
                        controller: locationController,
                        obscureText: false,readOnly: true,
                        onTap: () async {
                          Map<String,dynamic>? map = await Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>MapScreen(title: "Select Business Address")));

                          if(map!=null){
                            setState(() {
                              values = map;
                              locationController.text = map['address'];
                            });
                          }

                          },
                        decoration: InputDecoration(

                          hintText: 'enterLocationHint'.tr(),

                          hintStyle: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey
                          ),
                          prefixIcon: Icon(Icons.location_on_outlined,color: getIconColor(context),),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12),
                          disabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: darkGrey,
                              width: 0.6,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: darkGrey,
                              width: 0.6,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.red,
                              width: 0.3,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.red,
                              width: 0.3,
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                    SizedBox(height: 25,),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Theme(
                          data: ThemeData(
                            checkboxTheme: CheckboxThemeData(
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            unselectedWidgetColor: Colors.grey,
                          ),
                          child: Checkbox(
                            value: checkboxValue,
                            onChanged: (newValue) async {
                              setState(() => checkboxValue = newValue!);
                            },
                            activeColor: primaryColor,
                            checkColor: Colors.white,
                          ),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Text(
                              "noBusinessLocationText".tr(),
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 14,

                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),

                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5,),



                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Divider(),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: TextButton(
              onPressed: () async {

                if(checkboxValue!=true){
                  if(values==null){
                    Fluttertoast.showToast(msg: "businessLocationError".tr());
                  }else{
                    OnBoardingRequestModel obr = widget.data;
                    obr.address=values!['address'];
                    obr.longitude=values!['longitude'];
                    obr.latitude=values!['latitude'];

                    checkOnboarding(obr, context);


                  }

                }else{
                  final SharedPreferences prefs = await SharedPreferences.getInstance();

                  await prefs.setBool("noAddress",true);

                  checkOnboarding(widget.data, context);


                }


              },
              style: TextButton.styleFrom(

                elevation: 5,

              ),
              child: Text('nextStep'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),

          SizedBox(height: 5,),
        ],
      ),
      );
  }
}
