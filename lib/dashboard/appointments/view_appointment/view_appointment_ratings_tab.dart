import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class ViewAppointmentRatingsTab extends StatefulWidget {
  const ViewAppointmentRatingsTab({super.key});

  @override
  State<ViewAppointmentRatingsTab> createState() => _ViewAppointmentRatingsTabState();
}

class _ViewAppointmentRatingsTabState extends State<ViewAppointmentRatingsTab> {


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




          SizedBox(height: 20,),
          Container(
            padding: EdgeInsets.only(top: 20,left: 10,right: 10,bottom: 10),
            margin: EdgeInsets.only(left: 1,right: 1),
            decoration: BoxDecoration(

              // borderRadius: BorderRadius.all(Radius.circular(6)),
              color: getCardColor(context),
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
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          SizedBox(height: 10,),
                          Text(

                            "rated".tr(),
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),
                          SizedBox(height: 10,),
                      RatingBar.builder(
                        initialRating: 3,
                        minRating: 1,
                        direction: Axis.horizontal,
                        allowHalfRating: false,
                        itemCount: 5,
                        itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
                        itemBuilder: (context, _) => Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        onRatingUpdate: (rating) {
                          print(rating);
                        },
                      ),
                          SizedBox(height: 20,),
                          Text(

                            "comment".tr(),
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                                color: getTextColor(context)),
                          ),
                          Text(

                            "Excellent service!",
                            style: appFont(context,
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                          ),
                          SizedBox(height: 10,),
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
