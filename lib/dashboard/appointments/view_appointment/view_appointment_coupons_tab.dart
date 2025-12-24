import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class ViewAppointmentCouponsTab extends StatefulWidget {
  const ViewAppointmentCouponsTab({super.key});

  @override
  State<ViewAppointmentCouponsTab> createState() => _ViewAppointmentCouponsTabState();
}

class _ViewAppointmentCouponsTabState extends State<ViewAppointmentCouponsTab> {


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

              'coupons'.tr(),
              style: appFont(context,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: getTextColor(context)),
            ),
          ),

          SizedBox(height: 20,),
          Container(
            padding: EdgeInsets.only(top: 20,left: 30,right: 30,bottom: 30),
            margin: EdgeInsets.only(left: 1,right: 1),
            decoration: BoxDecoration(

              color: getCardColor(context),
              // borderRadius: BorderRadius.all(Radius.circular(6)),
                border: Border.all(color: getDividerColor(context),width: 1,style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(6)

            ),
            child: Container(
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
                hint: Text("-none-"),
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
          ),
          SizedBox(height: 20,),
          Divider(),
          SizedBox(height: 20,),





        ],
      ),
    );
  }
}
