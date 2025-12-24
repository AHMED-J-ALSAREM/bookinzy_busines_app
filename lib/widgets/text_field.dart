import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NormalTextField extends StatefulWidget {

  TextEditingController controller;
  String hintText;
  bool obscureText;
  TextInputType? keyboardType;
  TextDirection? textDirection;
  List<TextInputFormatter>? inputFormatters;
  bool enabled;
  int? maxLines;
  int? maxLength;
  void Function(String)? onChanged;
  void Function()? onTap;
  bool readOnly;
  Widget? prefixIcon;
  Widget? postfixIcon;

  NormalTextField({super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
    this.textDirection,
    this.enabled = true,
    this.maxLines = 1,
    this.maxLength,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
  this.prefixIcon,
    this.postfixIcon


  });

  @override
  State<NormalTextField> createState() => _NormalTextFieldState();
}

class _NormalTextFieldState extends State<NormalTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      onTap: widget.onTap,
      readOnly: widget.readOnly,
      obscureText: widget.obscureText,
      enabled: widget.enabled,
      maxLines: widget.maxLines,
      maxLength: widget.maxLength,
      keyboardType: widget.keyboardType,
      onChanged: widget.onChanged,
      textDirection: widget.textDirection,
      decoration: InputDecoration(
        hintText: widget.hintText,
        counterText: "",
        prefixIcon: widget.prefixIcon,
        hintStyle: TextStyle(fontFamily: "ReadexPro",
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: Colors.grey),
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
            color: darkGrey,//primaryColor,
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
        suffixIcon: widget.postfixIcon,
        //suffixIconConstraints: BoxConstraints.tight(Size(25,25))
      ),
      style: TextStyle(fontFamily: "ReadexPro",
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
    );
  }
}
