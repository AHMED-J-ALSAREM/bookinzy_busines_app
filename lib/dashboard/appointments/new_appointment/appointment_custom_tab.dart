import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class AppointmentCustomTab extends StatefulWidget {
  const AppointmentCustomTab({super.key});

  @override
  State<AppointmentCustomTab> createState() => _AppointmentCustomTabState();
}

class _AppointmentCustomTabState extends State<AppointmentCustomTab> {


  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final bool _allowLogin = false;

  String? _selectedCategory;

  final List<String> _categories = ["Hair", "Shave", "Massage"];


  final TextEditingController _dateController= TextEditingController();


  String? selectedTime2;

  bool checkboxValue = false;


  List<String> times = generateTimeSlots();


  @override
  Widget build(BuildContext context) {
    return  SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          SizedBox(
            height: 20,
          ),


          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(

              'customFields'.tr(),
              style: appFont(context,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: getTextColor(context)),
            ),
          ),

          SizedBox(height: 20,),
          Container(
            padding: EdgeInsets.only(top: 10,left: 10,right: 10,bottom: 0),
            margin: EdgeInsets.only(left: 1,right: 1),
            decoration: BoxDecoration(

              // borderRadius: BorderRadius.all(Radius.circular(6)),
                border: Border.all(color: getDividerColor(context),width: 1,style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(6)

            ),
            child:  Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(

                            "Custom_Field_1",
                            style: appFont(context,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: getTextColor(context)),
                          ),
                          SizedBox(height: 20,),
                          Text(

                            "Custom_Field_Text_1.1",
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),
                          SizedBox(height: 10,),
                          Text(

                            "Custom_Field_Text_1.2",
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),
                          SizedBox(height: 10,),
                          Text(

                            "Custom_Field_Text_1.3",
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),
                          Checkbox(value: true, onChanged: (s){}),
                          SizedBox(height: 10,),
                          Text(

                            "Custom_Field_Attachment_1.4",
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),

                          SizedBox(height: 20,),
                          Container(
                            height: 50,
                            padding: EdgeInsets.only(left: 10,bottom: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(Radius.circular(6)),
                                border: Border.all(
                                  color: primaryColor,
                                  width: 0.6,
                                ),
                                color: getCardColor(context)),
                            child: DropdownButton<String>(
                              items: [

                              ],
                              hint: Text("select".tr()),
                              isExpanded: true,
                              value: null,
                              underline: SizedBox.shrink(),
                              padding: EdgeInsets.only(top: 5),
                              style: appFont(context,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                              onChanged: (String? value) {},
                            ),
                          ),
                          SizedBox(height: 20,),


                        ],
                      ),
                    ),

                  ],
                ),

              ],
            ),
          ),
          SizedBox(height: 25,),






        ],
      ),
    );
  }
}
