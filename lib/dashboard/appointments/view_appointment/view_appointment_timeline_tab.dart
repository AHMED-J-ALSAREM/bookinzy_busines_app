import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class ViewAppointmentTimelineTab extends StatefulWidget {
  const ViewAppointmentTimelineTab({super.key});

  @override
  State<ViewAppointmentTimelineTab> createState() => _ViewAppointmentTimelineTabState();
}

class _ViewAppointmentTimelineTabState extends State<ViewAppointmentTimelineTab> {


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
          SizedBox(height: 20,),

          Column(
            children: [
              Container(
                decoration: BoxDecoration(
                    color: primaryColor
                ),
                child: Row(
                  children: [
                    SizedBox(width: 15,height: 28,),
                    Text(
                      'appointmentTimeline'.tr(),
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getCardColor(context)),
                    ),

                  ],
                ),
              ),
              Column(
                children: [

                  Container(
                    padding: EdgeInsets.only(top: 20,left: 10,right: 10,bottom: 10),
                    margin: EdgeInsets.only(left: 1,right: 1,top: 20,bottom: 0),
                    decoration: BoxDecoration(

                      // borderRadius: BorderRadius.all(Radius.circular(6)),
                        color: getCardColor(context),
                        border: Border.all(color: getDividerColor(context),width: 1,style: BorderStyle.solid),


                    ),
                    child:  Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [

                                  Row(
                                    children: [
                                      Text(

                                        "bookingCreated".tr(),
                                        style: appFont(context,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: getTextColor(context)),
                                      ),
                                      Spacer(),
                                      Text(

                                        "12:00:00 20/9/2023 AM",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                 Row(children: [
                                   Text(

                                     "bookingBy".tr(),
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w400,
                                         color: getTextColor(context)),
                                   ),
                                   Text(

                                     " Sales Ahmed",
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w600,
                                         color: getTextColor(context)),
                                   ),
                                 ],),
                                ],
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 20,left: 10,right: 10,bottom: 10),
                    margin: EdgeInsets.only(left: 1,right: 1,top: 20,bottom: 0),
                    decoration: BoxDecoration(

                      // borderRadius: BorderRadius.all(Radius.circular(6)),
                        color: getCardColor(context),
                        border: Border.all(color: getDividerColor(context),width: 1,style: BorderStyle.solid),


                    ),
                    child:  Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [

                                  Row(
                                    children: [
                                      Text(

                                        "statusUpdated".tr(),
                                        style: appFont(context,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: getTextColor(context)),
                                      ),
                                      Spacer(),
                                      Text(

                                        "12:00:00 20/9/2023 AM",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                 Row(children: [
                                   Text(

                                     "bookingBy".tr(),
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w400,
                                         color: getTextColor(context)),
                                   ),
                                   Text(

                                     " Dr. Ahmed",
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w600,
                                         color: getTextColor(context)),
                                   ),
                                 ],),
                                ],
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 20,left: 10,right: 10,bottom: 10),
                    margin: EdgeInsets.only(left: 1,right: 1,top: 20,bottom: 10),
                    decoration: BoxDecoration(

                      // borderRadius: BorderRadius.all(Radius.circular(6)),
                        color: getCardColor(context),
                        border: Border.all(color: getDividerColor(context),width: 1,style: BorderStyle.solid),


                    ),
                    child:  Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [

                                  Row(
                                    children: [
                                      Text(

                                        "bookingUpdated".tr(),
                                        style: appFont(context,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w400,
                                            color: getTextColor(context)),
                                      ),
                                      Spacer(),
                                      Text(

                                        "12:00:00 20/9/2023 AM",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 10,),
                                 Row(children: [
                                   Text(

                                     "bookingBy".tr(),
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w400,
                                         color: getTextColor(context)),
                                   ),
                                   Text(

                                     " Dr. Ahmed",
                                     style: appFont(context,
                                         fontSize: 16,
                                         fontWeight: FontWeight.w600,
                                         color: getTextColor(context)),
                                   ),
                                 ],),
                                ],
                              ),
                            ),

                          ],
                        ),

                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}
