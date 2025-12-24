import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:swipeable_button_view/swipeable_button_view.dart';

class SwipeableButtonSheet extends StatefulWidget {

 Future<void> Function()? delete;
  SwipeableButtonSheet({super.key,this.delete});

  @override
  State<SwipeableButtonSheet> createState() => _SwipeableButtonSheetState();
}

class _SwipeableButtonSheetState extends State<SwipeableButtonSheet> {

  bool isFinished = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              'DELETE',
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: textDarkBlue),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(

              "Are you sure you want to delete?",
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,

                  color: textDarkBlue),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30,),
          Localizations.override(
            context: context,
            locale: context.fallbackLocale,
            child: SwipeableButtonView(
              buttonText: 'SWIPE TO CONFIRM DELETE',

              buttonWidget: Container(
                child: Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.grey,
                ),),
              activeColor: Colors.redAccent,
              isFinished: isFinished,
              onWaitingProcess: () {
                Future.delayed(Duration(seconds: 1), () {
                  setState(() {
                    isFinished = true;
                  });
                });
              },
              onFinish: () async {
                if(widget.delete!=null){

                  await widget.delete!();
                }
               Navigator.of(context).pop();
               Fluttertoast.showToast(msg: "Deleted Success");
                setState(() {
                  isFinished = false;
                });
              },
            ),
          ),
          SizedBox(height: 20,),
          CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),

        ],


      ),
    );
  }
}
class SwipeableCompleteSheet extends StatefulWidget {
  const SwipeableCompleteSheet({super.key});

  @override
  State<SwipeableCompleteSheet> createState() => _SwipeableCompleteSheetState();
}

class _SwipeableCompleteSheetState extends State<SwipeableCompleteSheet> {

  bool isFinished = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              'COMPLETE',
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: textDarkBlue),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Text(

              "Are you sure you want to complete?",
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,

                  color: textDarkBlue),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 30,),
          Localizations.override(
            context: context,
            locale: context.fallbackLocale,
            child: SwipeableButtonView(
              buttonText: 'SWIPE TO CONFIRM COMPLETE',

              buttonWidget: Container(
                child: Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.grey,
                ),),
              activeColor: Colors.green,
              isFinished: isFinished,
              onWaitingProcess: () {
                Future.delayed(Duration(seconds: 1), () {
                  setState(() {
                    isFinished = true;
                  });
                });
              },
              onFinish: () async {
                Navigator.of(context).pop();
                Fluttertoast.showToast(msg: "completedSuccess".tr());

                //TODO: For reverse ripple effect animation
                setState(() {
                  isFinished = false;
                });
              },
            ),
          ),
          SizedBox(height: 20,),
          CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),

        ],


      ),
    );
  }
}
