import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';

class BackGoButton extends StatelessWidget {

  BuildContext context;
  BackGoButton({super.key,required this.context});

  @override
  Widget build(BuildContext context2) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).pop();
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Container(
          child: Icon(
            Icons.arrow_back,
            color: black,
            size: 28,
          ),
        ),
      ),
    );
  }
}
