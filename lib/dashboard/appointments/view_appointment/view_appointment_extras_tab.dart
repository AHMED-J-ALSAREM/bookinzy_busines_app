import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/appointment_extra_model.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class ViewAppointmentExtrasTab extends StatefulWidget {

  AppointmentModel appointment;

  ViewAppointmentExtrasTab({super.key, required this.appointment});

  @override
  State<ViewAppointmentExtrasTab> createState() => _ViewAppointmentExtrasTabState();
}

class _ViewAppointmentExtrasTabState extends State<ViewAppointmentExtrasTab> {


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
  void initState() {

    super.initState();
  }




  @override
  Widget build(BuildContext context) {
    AppointmentProvider pro =Provider.of<AppointmentProvider>(context);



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

          pro.appointmentExtras!=null?
          pro.appointmentExtras!.isNotEmpty?
          Column(
            children: (pro.appointmentExtras!.map((e)  {



              ServiceExtraModel? serviceExtra = pro.serviceExtras?.where((element) => element.id==e.extraId).toList().firstOrNull;


              return AppointmentExtraItem(appointmentExtra:e,serviceExtra:serviceExtra);
            }).toList()),
          ):Center(child: Text("No Extras Found"),):Center(child: Text("No Extras Found"),)






        ],
      ),
    );
  }
}

class AppointmentExtraItem extends StatefulWidget {

  AppointmentExtraModel appointmentExtra;
  ServiceExtraModel? serviceExtra;

  AppointmentExtraItem({super.key,  this.serviceExtra,required this.appointmentExtra});

  @override
  _AppointmentExtraItemState createState() => _AppointmentExtraItemState();
}

class _AppointmentExtraItemState extends State<AppointmentExtraItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 0),
      margin: EdgeInsets.only(left: 1, right: 1, bottom: 20),
      decoration: BoxDecoration(
        border: Border.all(color: getDividerColor(context), width: 1, style: BorderStyle.solid),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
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
                        Expanded(
                          child: Text(
                            widget.serviceExtra?.name??"",
                            style: appFont(context,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context),
                            ),
                          ),
                        ),
                        Container(
                          width: 50,
                          height: 30,
                          padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(color: Colors.green),
                          child: Center(
                            child: Text(
                              "${widget.appointmentExtra.quantity??1}X",
                              style: TextStyle(
                                fontSize: 12,
                                color: getCardColor(context),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "duration1".tr(),
                          style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          "${widget.appointmentExtra.duration?.toString()??"0"}m",
                          style: appFont(context,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: getTextColor(context),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "price1".tr(),
                          style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          double.tryParse(widget.appointmentExtra.price??"")?.toStringAsFixed(2)??"0.0",
                          style: appFont(context,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: getTextColor(context),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          "quantity1".tr(),
                          style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          widget.appointmentExtra.quantity?.toString()??"1",
                          style: appFont(context,
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            color: getTextColor(context),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

