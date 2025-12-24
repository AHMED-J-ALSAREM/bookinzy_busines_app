import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';

class DefaultMessageSheet extends StatefulWidget {

  String message;

  DefaultMessageSheet({super.key,required this.message});

  @override
  State<DefaultMessageSheet> createState() => _DefaultMessageSheetState();
}

class _DefaultMessageSheetState extends State<DefaultMessageSheet> {
  bool isFinished = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error,color: primaryColor,size: 60,),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              widget.message,
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: textDarkBlue),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            height: 0,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 20),
            child: Row(
              children: [
                Spacer(),
                Expanded(
                  flex: 3,
                  child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: TextButton(
                        onPressed: () async {
                          Navigator.pop(context);
                        },
                        style: TextButton.styleFrom(
                          elevation: 5,  backgroundColor: primaryColor
                        ),
                        child: Text('OK', style: TextStyle(fontSize: 18,color: Colors.white)),
                      )),
                ),
                Spacer()

              ],
            ),
          ),
          SizedBox(
            height: 30,
          ),

        ],
      ),
    );
  }
}
