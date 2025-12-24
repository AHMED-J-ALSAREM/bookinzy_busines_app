import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/text_direction.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class NormalPhoneField extends StatefulWidget {
  void Function()? onTap;
  String selectedCode;
  TextEditingController controller;


  NormalPhoneField({super.key,this.onTap,required this.selectedCode,required this.controller});

  @override
  State<NormalPhoneField> createState() => _NormalPhoneFieldState();
}

class _NormalPhoneFieldState extends State<NormalPhoneField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        textDirection: leftToRightDirection,
        children: [
          GestureDetector(
            onTap: widget.onTap,
            child: Container(
              height: 48,
              width: 80,
              padding: EdgeInsets.only(left: 10, bottom: 0),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(6)),
                  border: Border.all(
                    color: primaryColor,
                    width: 0.6,
                  ),
                  color: Colors.white),
              child: Row(
                textDirection: leftToRightDirection,
                children: [
                  Text(
                    widget.selectedCode,
                    textDirection: leftToRightDirection,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                  ),
                  Spacer(),
                  Icon(Icons.arrow_drop_down)
                ],
              ),
            ),
          ),
          Expanded(child: NormalTextField(controller: widget.controller, hintText: "phoneHint".tr(),keyboardType: TextInputType.phone,textDirection: leftToRightDirection,maxLength: 10,)),
          /*  Expanded(
                              child: TextFormField(
                                controller: _phoneController,
                                obscureText: false,
                                decoration: InputDecoration(
                                  labelText: 'Phone Number',
                                  hintText: 'Enter phone number here...',
                                  labelStyle: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.grey),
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
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(6)),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: darkGrey,
                                      width: 0.6,
                                    ),
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(6)),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: primaryColor,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(6)),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.red,
                                      width: 0.3,
                                    ),
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(6)),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Colors.red,
                                      width: 0.3,
                                    ),
                                    borderRadius: BorderRadius.horizontal(
                                        right: Radius.circular(6)),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                                style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),*/
        ],
      ),
    );
  }
}
