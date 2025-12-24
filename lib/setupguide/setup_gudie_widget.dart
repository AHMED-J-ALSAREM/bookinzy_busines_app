import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SetupGuideWidget extends StatelessWidget {
  BuildContext context;

  SetupGuideWidget({super.key, required this.context});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: "setup",
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
            //borderRadius: BorderRadius.all(Radius.circular(6)),
            color: primaryColor),
        child: Row(
          children: [
            Container(
              height: 55,
              width: 55,
              padding: EdgeInsets.all(5),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                      value: 0.64,
                      color: offWhite,
                      backgroundColor: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white.withOpacity(0.2)
                          : textDarkBlue.withOpacity(0.5),
                      strokeWidth: 5),
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '64%',
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: offWhite),
                        ),
                        Text(
                          'completed'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 5,
                              fontWeight: FontWeight.bold,
                              color: offWhite),
                        ),
                      ],
                    ),
                  )
                ],
              )),
            SizedBox(
              width: 5,
            ),
            Expanded(
              child: Text(
                'Complete your setup',
                style: TextStyle(fontFamily: "ReadexPro",
                    fontSize: 15, fontWeight: FontWeight.w600, color: offWhite),
              ),
            ),
            SizedBox(
              width: 12,
            ),
            Icon(Icons.navigate_next_sharp,color: Colors.white,size: 30,),



          ],
        ),
      ),
    );
  }
}
