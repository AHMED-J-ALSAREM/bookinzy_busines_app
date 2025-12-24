import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class ViewAppointmentNotesTab extends StatefulWidget {
  const ViewAppointmentNotesTab({super.key});

  @override
  State<ViewAppointmentNotesTab> createState() => _ViewAppointmentNotesTabState();
}

class _ViewAppointmentNotesTabState extends State<ViewAppointmentNotesTab> {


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

              'notes'.tr(),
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
            child:
            SizedBox(
              child: TextFormField(
                controller: TextEditingController(),
                obscureText: false,
                maxLines: 5,
                decoration: InputDecoration(

                  hintText: 'This is a VIP Client',

                  hintStyle: appFont(context,
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.grey
                  ),


                  contentPadding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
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
                      color: primaryColor,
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
                  fillColor: getCardColor(context),
                ),
                style: appFont(context,
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                ),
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
