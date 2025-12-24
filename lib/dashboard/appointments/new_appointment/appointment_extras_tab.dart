import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class AppointmentExtrasTab extends StatefulWidget {
  const AppointmentExtrasTab({super.key});

  @override
  State<AppointmentExtrasTab> createState() => _AppointmentExtrasTabState();
}

class _AppointmentExtrasTabState extends State<AppointmentExtrasTab> {


  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool _allowLogin = false;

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

              'extras'.tr(),
              style: appFont(context,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: getTextColor(context)),
            ),
          ),

          SizedBox(height: 20,),
          Row(
            children: [
              Switch(
                  value: _allowLogin,
                  onChanged: (val) {
                    setState(() {
                      _allowLogin = val;
                    });
                  }),
              SizedBox(
                width: 10,
              ),
              Text(
                'Include Dental Service',
                style: appFont(context,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: getTextColor(context)),
                textAlign: TextAlign.start,
              )
            ],
          ),
          if(_allowLogin)
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                SizedBox(
                  height: 50,
                  child: TextFormField(
                    controller: _dateController,

                    obscureText: false,
                    //  enabled: false,

                    decoration: InputDecoration(

                      hintText: '0.00',

                      hintStyle: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: Colors.grey
                      ),

                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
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
                Text("min quantity:0, max quantity:1"),
                SizedBox(height: 25,),
              ],
            ),
          SizedBox(height: 25,),






        ],
      ),
    );
  }
}
