import 'package:bookinzy/api/add_address_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/map_screen.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class EditLocationScreen extends StatefulWidget {
  const EditLocationScreen({super.key});

  @override
  _EditLocationScreenState createState() => _EditLocationScreenState();
}

class _EditLocationScreenState extends State<EditLocationScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  TextEditingController locationController = TextEditingController();
  Map<String, dynamic>? values;
  bool checkboxValue = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SetupGuideWidget(context: context)),
            SizedBox(
              height: 8,
            ),
            Align(
              alignment: AlignmentDirectional(1.00, 0.00),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    child: Icon(
                      Icons.close,
                      color: getIconColor(context),
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                    flex: 5,
                    child: Divider(
                      color: primaryColor,
                      thickness: 2,
                    )),
                Expanded(flex: 0, child: Divider(color: getDividerColor(context))),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-0.9, 0.00),
                      child: Text(
                        'editLocation'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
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
                          SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: locationController,
                              obscureText: false,
                              readOnly: true,
                              onTap: () async {
                                Map<String, dynamic>? map = await Navigator.of(
                                        context)
                                    .push(CupertinoPageRoute(
                                        builder: (context) => MapScreen(
                                            title: "selectBusinessAddress".tr())));

                                if (map != null) {
                                  setState(() {
                                    values = map;
                                    locationController.text = map['address'];
                                  });
                                }
                              },
                              decoration: InputDecoration(
                                hintText: "enterLocationHint".tr(),
                                hintStyle: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
                                prefixIcon: Icon(
                                  Icons.location_on_outlined,
                                  color: Colors.black,
                                ),
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 12),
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
                                fillColor: getCardColor(context),
                              ),
                              style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 25,
                          ),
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
                          SizedBox(
                            height: 5,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                            flex: 0,
                            child: Divider(
                              color: primaryColor,
                              thickness: 2,
                            )),
                        Expanded(flex: 4, child: Divider(color: getDividerColor(context))),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
/*

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(

                              'Billing details for client sale',
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: getTextColor(context)),
                            ),
                          ),


                          SizedBox(height: 10,),
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: RichText(text: TextSpan(children: [
                              TextSpan(
                                text:"These details will appear on the client\'s sale receipt for this location as well as the information you\'ve configured in your",
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                              ),
                              TextSpan(
                                text:" Receipt Template ",
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: primaryColor),
                              ),
                              TextSpan(
                                text:"settings.",
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                              ),
                              TextSpan(
                                text:"\nPlease enter an address below to continue.",
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.red),
                              ),
                            ]),

                            )
                          ),
                          SizedBox(height: 20,),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                            decoration: BoxDecoration(

                                borderRadius: BorderRadius.all(Radius.circular(6)),
                                border: Border.all(color: Colors.black12,width: 0.8)

                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(

                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Text(

                                            'Company Name',
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                color: getTextColor(context)),
                                          ),
                                          Text(

                                            'Bookinzy',
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                                color: getTextColor(context)),
                                          ),

                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 12,),
                                    GestureDetector(
                                      onTap: (){


                                        Navigator.of(context).pop();

                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(0.0),
                                        child: Container(
                                          child:  GestureDetector(
                                            onTap: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text(
                                              'Edit',
                                              style: TextStyle(fontFamily: "ReadexPro",
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: primaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 20,),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(

                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Text(

                                            'Address',
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                color: getTextColor(context)),
                                          ),
                                          GestureDetector(
                                            onTap: (){


                                              Navigator.of(context).pop();

                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(0.0),
                                              child: Container(
                                                child:  GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text(
                                                    '+ Add',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.w600,
                                                        color: primaryColor),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )

                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 12,),
                                    GestureDetector(
                                      onTap: (){


                                        Navigator.of(context).pop();

                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Container(
                                          child:  GestureDetector(
                                            onTap: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text(
                                              '',
                                              style: TextStyle(fontFamily: "ReadexPro",
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: primaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 20,),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(

                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                          Text(

                                            'VAT Number',
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                                color: getTextColor(context)),
                                          ),
                                          GestureDetector(
                                            onTap: (){


                                              Navigator.of(context).pop();

                                            },
                                            child: Padding(
                                              padding: const EdgeInsets.all(0.0),
                                              child: Container(
                                                child:  GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                  child: Text(
                                                    '+ Add',
                                                    style: TextStyle(fontFamily: "ReadexPro",
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w600,
                                                        color: primaryColor),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )

                                        ],
                                      ),
                                    ),
                                    SizedBox(width: 12,),
                                    GestureDetector(
                                      onTap: (){


                                        Navigator.of(context).pop();

                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Container(
                                          child:  GestureDetector(
                                            onTap: () {
                                              Navigator.of(context).pop();
                                            },
                                            child: Text(
                                              '',
                                              style: TextStyle(fontFamily: "ReadexPro",
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w600,
                                                  color: primaryColor),
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  ],
                                ),

                                SizedBox(height: 20,),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

*/
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Divider(color: getDividerColor(context)),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  var pro = Provider.of<UserProvider>(context, listen: false);
                  if (checkboxValue) {
                    pro.setUser(pro.user!..address = "null");
                    Navigator.of(context).pop(true);
                    return;
                  }
                  if(values==null){
                    Fluttertoast.showToast(msg: "businessLocationError".tr());
                    return;
                  }

                  bool val = await addAddressApi(
                      address: values!["address"],
                      lat: values!['latitude'],
                      long: values!['longitude'],
                      token: pro.token!);

                  pro.setUser(pro.user!..address = values!["address"]);
                  pro.setUser(pro.user!..longitude =  values!['longitude']);
                  pro.setUser(pro.user!..latitude = values!['latitude']);

                  if (val) {
                    Navigator.of(context).pop(true);
                  } else {
                    Fluttertoast.showToast(msg: "error".tr());
                    Navigator.of(context).pop();
                  }
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child: Text('save'.tr(), style: TextStyle(fontSize: 18,color: Colors.white)),
              ),
            ),
            SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}
