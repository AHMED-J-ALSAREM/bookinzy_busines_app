import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class AppointmentCouponsTab extends StatefulWidget {
  const AppointmentCouponsTab({super.key});

  @override
  State<AppointmentCouponsTab> createState() => _AppointmentCouponsTabState();
}

class _AppointmentCouponsTabState extends State<AppointmentCouponsTab> {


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
          SizedBox(height: 20,),





        ],
      ),
    );
  }
}
