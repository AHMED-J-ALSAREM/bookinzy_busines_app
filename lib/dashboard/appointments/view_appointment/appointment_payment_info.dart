import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/enums/payment_status_enum.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/build_dropdown.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class ViewAppointmentPaymentInfo extends StatefulWidget {

  AppointmentModel appointment;
  ViewAppointmentPaymentInfo({super.key,required this.appointment});

  @override
  _ViewAppointmentPaymentInfoState createState() => _ViewAppointmentPaymentInfoState();
}

class _ViewAppointmentPaymentInfoState extends State<ViewAppointmentPaymentInfo> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final int _currentIndex = 0;

  bool checkboxValue = false;
  @override
  void initState() {


    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    AppointmentModel appointment = widget.appointment;
    AppointmentStatus? status =appointmentStatusList.where((element) => element.label.toLowerCase()==appointment.status).firstOrNull;

    final appointmentProvider = Provider.of<AppointmentProvider>(context);


    String? servicePrice = appointmentProvider.appointmentPrices?.where((element) => element.uniqueKey=="service_price").firstOrNull?.price;
    String? serviceExtra = appointmentProvider.appointmentPrices?.where((element) => element.uniqueKey=="service_extra").firstOrNull?.price;
    String? discount = appointmentProvider.appointmentPrices?.where((element) => element.uniqueKey=="discount").firstOrNull?.price;
    String? tax = appointmentProvider.appointmentPrices?.where((element) => element.uniqueKey=="tax-1").firstOrNull?.price;


    double total = (double.tryParse(servicePrice??"")??0.00)+(double.tryParse(serviceExtra??"")??0.00)-(double.tryParse(discount??"")??0.00);
    double totalWithTax = total+(double.tryParse(tax??"")??0.00);
    double paidAmount = (double.tryParse(appointment.paidAmount??"0.00")??0.00);
    double dueAmount = (totalWithTax-(double.tryParse(appointment.paidAmount??"0.00")??0.00));

    PaymentStatus? paymentStatusExtension = PaymentStatusExtension.fromString(appointment.paymentStatus);

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Container(
              color: getCardColor(context),
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 30,
                  ),

                  Row(
                    children: [
                      Text(

                        'paymentInfo'.tr(args: [appointment.id.toString()]),
                        style: appFont(context,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: (){


                          Navigator.of(context).pop();

                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            child: Icon(
                              Icons.close,
                              color: black,
                              size: 28,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),


                  SizedBox(
                    height: 10,
                  ),

                  Container(
                    color: getCardColor(context),
                    child: Column(
                      children: [
                        Column(
                          children: [


                            Divider(),

                            SizedBox(height: 20,),
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                "servicePrice".tr(),
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: TextEditingController(text: servicePrice),
                                obscureText: false,
                                keyboardType: TextInputType.numberWithOptions(signed: true),
                                decoration: InputDecoration(

                                  hintText: '300.00',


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
                            SizedBox(height: 20,),
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                "extraServicePrice".tr(),
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: TextEditingController(text: serviceExtra),
                                obscureText: false,
                                keyboardType: TextInputType.numberWithOptions(signed: true),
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
                            SizedBox(height: 20,),
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                "discount".tr(),
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: TextEditingController(text: discount),
                                obscureText: false,
                                keyboardType: TextInputType.numberWithOptions(signed: true),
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
                            SizedBox(height: 20,),
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                "paidAmount".tr(),
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                              ),
                            ),
                            SizedBox(height: 5,),
                            SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: TextEditingController(text: paidAmount.toStringAsFixed(2)),
                                obscureText: false,
                                keyboardType: TextInputType.numberWithOptions(signed: true),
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
                            SizedBox(height: 20,),

                            buildDropdown<String>(
                              label: 'paymentStatus'.tr(),
                              hint: 'select'.tr(),
                              value: paymentStatusExtension.displayName,
                              list: buildPaymentLabelsItems(),
                              items: buildPaymentDropdownItems(),
                              onChanged: (value) => appointmentProvider.selectStatus(value!),
                            ),
                          /*  SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: TextEditingController(),
                                obscureText: false,
                                decoration: InputDecoration(

                                  hintText: 'Pending',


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
                            ),*/
                            SizedBox(height: 25,),
                            Divider(),

                            Container(
                              height: 65,
                              padding: EdgeInsetsDirectional.fromSTEB(0, 10, 0, 10),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: TextButton(
                                        onPressed: () async {
                                          showModalBottomSheet(
                                            context: context,
                                            builder: (context) {
                                              return SwipeableCompleteSheet();
                                            },
                                          );
                                        },
                                        style: TextButton.styleFrom(

                                          elevation: 5,padding: EdgeInsets.zero,backgroundColor: Colors.green,

                                        ),

                                        child: Text('complete'.tr(),style: TextStyle(fontSize: 14,color: getCardColor(context))),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 3,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: TextButton(
                                        onPressed: () async {
                                           Navigator.of(context).pop();
                                        },

                                        style: TextButton.styleFrom(

                                            elevation: 5,padding: EdgeInsets.zero,backgroundColor: getCardColor(context),side: BorderSide(color: Colors.grey)
                                        ),

                                        child: Text('cancel'.tr(),style: TextStyle(fontSize: 14,color: Colors.black)),
                                      ),
                                    ),
                                  ),

                                  Expanded(
                                    flex: 3,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4),
                                      child: TextButton(
                                        onPressed: () async {

                                          Navigator.of(context).pop();
                                          },
                                        style: TextButton.styleFrom(

                                            elevation: 5,padding: EdgeInsets.zero,backgroundColor: primaryColor

                                        ),

                                        child: Text('save'.tr(),style: TextStyle(fontSize: 14,color: getCardColor(context))),
                                      ),
                                    ),
                                  ),


                                ],
                              ),
                            ),
                            Divider(),
                          ],
                        )
                      ],
                    ),
                  ),

                  SizedBox(height: 5,),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

}
