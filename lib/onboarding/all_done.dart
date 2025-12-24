import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/setupguide/setup_guide.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AllDoneScreen extends StatefulWidget {
  const AllDoneScreen({super.key});


  @override
  State<AllDoneScreen> createState() => _AllDoneScreenState();
}

class _AllDoneScreenState extends State<AllDoneScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    Future.delayed(Duration(seconds: 3)).then((value) => Navigator.of(context).pushAndRemoveUntil(CupertinoPageRoute(builder: (context)=>SetupGuide()),(route) => false,));
    super.didChangeDependencies();
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/onboarding/check.png",width: MediaQuery.of(context).size.width/4),
              SizedBox(height: 10,),
              Text("businessAccountCompletionMessage".tr() ,style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: getTextColor(context)),)
            ],
          ),
        ),
      );
  }
}
