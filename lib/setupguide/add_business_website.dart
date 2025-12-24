import 'package:bookinzy/api/add_website_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/providers/user_provider.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddBusinessWebsite extends StatefulWidget {
  const AddBusinessWebsite({super.key});

  @override
  _AddBusinessWebsiteState createState() => _AddBusinessWebsiteState();
}

class _AddBusinessWebsiteState extends State<AddBusinessWebsite> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController websiteController = TextEditingController();

  bool checkboxValue = false;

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
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
                onTap: (){
                  Navigator.of(context).pop();
                },
                child: SetupGuideWidget(context: context)),
            SizedBox(height: 8,),
            Align(
              alignment: AlignmentDirectional(1.00, 0.00),
              child: GestureDetector(
                onTap: (){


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
                    child: Divider(color: primaryColor,thickness: 2,)),
                Expanded(
                    flex: 0,
                    child: Divider()),
              ],
            ),
            SizedBox(height: 10,),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Align(
                      alignment: AlignmentDirectional(-0.9, 0.00),
                      child: Text(

                        'businessWebsite'.tr(),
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

                          SizedBox(height: 20,),
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(
                              "whatsBusinessWebsite".tr(),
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
                              controller: websiteController,
                              obscureText: false,
                              decoration: InputDecoration(

                                hintText: 'enterWebsiteHint'.tr(),

                                hintStyle: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey
                                ),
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
                                fillColor: getCardColor(context),
                              ),
                              style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                          ),
                          SizedBox(height: 25,),
                       /*   Row(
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
                                    "I don\'t have a business website",
                                    style: TextStyle(fontFamily: "ReadexPro",
                                        fontSize: 14,

                                        fontWeight: FontWeight.normal,
                                        color: getTextColor(context)),

                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 5,),*/
                        ],
                      ),
                    ),

                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Expanded(
                            flex: 0,
                            child: Divider(color: primaryColor,thickness: 2,)),
                        Expanded(
                            flex: 4,
                            child: Divider(color: getDividerColor(context))),
                      ],
                    ),
                    SizedBox(height: 10,),




                  ],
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
                  if(websiteController.text.isEmpty){
                  Fluttertoast.showToast(msg: "websiteError".tr());
                  return;
                }
                  String token = Provider.of<UserProvider>(context,listen: false).token!;
                  bool check = await addWebsiteApi(website: websiteController.text, token: token);

                  if (check) {
                    var pro = Provider.of<UserProvider>(context, listen: false);

                    pro.setUser(pro.user!..website = websiteController.text);

                    Navigator.of(context).pop(true);
                  } else {
                    Fluttertoast.showToast(msg: "error".tr());
                    Navigator.of(context).pop();
                  }


                },
                style: TextButton.styleFrom(

                  elevation: 5,

                ),
                child: Text('save'.tr(),style: TextStyle(fontSize: 18,color:Colors.white)),
              ),
            ),

            SizedBox(height: 5,),
          ],
        ),
      ),
    );
  }
}
