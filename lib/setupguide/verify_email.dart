import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class VerifyEmailScreen extends StatefulWidget {
  String email;
  VerifyEmailScreen({super.key, required this.email});

  @override
  _VerifyEmailScreenState createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();


  int size=0;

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
            Stack(
              children: [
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

              ],
            ),

            Row(
              children: [
                Expanded(
                    flex: 0,
                    child: Divider(color: primaryColor,thickness: 2,)),
                Expanded(
                    flex: 1,
                    child: Divider(color: getDividerColor(context))),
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

                      SizedBox(height: 10,),

                      SizedBox(height: 10,),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(

                          'verifyEmail'.tr(),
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
                          'verificationLinkSent'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          widget.email,
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(height: 20,),





                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 10,),
            Divider(color: getDividerColor(context)),
            SizedBox(height: 10,),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(context).pop();


                },
                style: TextButton.styleFrom(

                  elevation: 5,

                ),
                child: Text('done'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
              ),
            ),

            SizedBox(height: 5,),
          ],
        ),
      ),
    );
  }
}
