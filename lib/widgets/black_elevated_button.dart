import 'package:flutter/material.dart';

class BlackElevatedButton extends StatelessWidget {

  String text;
  void Function()? onPressed;
  IconData? icon;

  BlackElevatedButton({super.key,required this.text,required this.onPressed,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(

            elevation: 5,
            backgroundColor: Colors.black

        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon!=null?
            Icon(icon,color: Colors.white,size: 20,):Container(),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 5.0),
              child: Text(text,style: TextStyle(fontSize: 13,color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
