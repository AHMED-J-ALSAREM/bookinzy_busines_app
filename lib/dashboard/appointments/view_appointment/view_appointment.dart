import 'package:bookinzy/api/appointments/appointment_extras/get_appointment_extra_api.dart';
import 'package:bookinzy/api/appointments/appointment_prices/get_appointment_prices_api.dart';
import 'package:bookinzy/api/services/extra/get_service_extra.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/new_appointment.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_payment_info.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_receipt.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/create_payment_link.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_coupons_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_custom_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_details_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_extras_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_invoices_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_notes_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_ratings_tab.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_timeline_tab.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:bookinzy/widgets/text_direction.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class ViewAppointment extends StatefulWidget {

  AppointmentModel appointment;
  ViewAppointment({super.key, required this.appointment});

  @override
  _ViewAppointmentState createState() => _ViewAppointmentState();
}

class _ViewAppointmentState extends State<ViewAppointment> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int _currentIndex = 0;

  bool checkboxValue = false;



  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {

      AppointmentProvider pro =Provider.of<AppointmentProvider>(context, listen: false);

      await pro.initializeData(null);
      pro.appointmentPrices = await getAppointmentPricesApi(appointmentId:widget.appointment.id??0);

      pro.appointmentExtras = await getAppointmentExtrasApi(appointmentId:widget.appointment.id??0);

      if(pro.appointmentExtras!=null){
        pro.serviceExtras = await getServiceExtraApi(widget.appointment.serviceId??0);
        print(pro.serviceExtras?.length);
        pro.serviceExtras ??= [];
      }else{
        pro.appointmentExtras=[];
      }


    });
   // getData();


    super.initState();
  }

  /*getData() async {
    appointmentPrices = await getAppointmentPricesApi(appointmentId:widget.appointment.id??0);

    setState(() {

      print(appointmentPrices?.map((e) => e.toJson()));
    });
  }*/

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    AppointmentModel appointment = widget.appointment;
    AppointmentStatus? status =appointmentStatusList.where((element) => element.label.toLowerCase()==appointment.status).firstOrNull;

    final appointmentProvider = Provider.of<AppointmentProvider>(context);
    LocationModel? location = appointmentProvider.locations.where((element) => element.id==appointment.locationId).firstOrNull;
    ServiceModel? service = appointmentProvider.services.where((element) => element.id==appointment.serviceId).firstOrNull;
    StaffModel? staff = appointmentProvider.staffs.where((element) => element.id==appointment.staffId).firstOrNull;
    CustomerModel? customer = appointmentProvider.customers.where((element) => element.id==appointment.customerId).firstOrNull;


    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
          ),
          Align(
            alignment: AlignmentDirectional(1.00, 0.00),
            child: GestureDetector(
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
          ),
          Divider(),

          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Text(

                'appointmentInfo'.tr(args: [appointment.id.toString()]),
                style: appFont(context,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: getTextColor(context)),
              ),
            ),
          ),


          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildTab(0, "appointmentDetails".tr(), width: 130, borderRadius: BorderRadius.all(
                         Radius.circular(20),

                        )),
                        _buildTab(2, "extras".tr(), width: 70, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(3, "customFields".tr(), width: 100, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(4, "coupons".tr(), width: 70, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(5, "invoices".tr(), width: 100, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(6, "ratings".tr(), width: 100, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(7, "timeline".tr(), width: 100, borderRadius: BorderRadius.all(
                          Radius.circular(20),

                        )),
                        _buildTab(8, "notes".tr(), width: 100, borderRadius: BorderRadius.all(
                        Radius.circular(20),

                  )),
                      ],
                    ),
                  ),
                ),
                Divider(),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: [
                      ViewAppointmentDetailTab(appointment: widget.appointment,),
                      ViewAppointmentDetailTab(appointment: widget.appointment),
                      ViewAppointmentExtrasTab(appointment:widget.appointment),
                      ViewAppointmentCustomTab(),
                      ViewAppointmentCouponsTab(),
                      ViewAppointmentInvoicesTab(appointment:widget.appointment),
                      ViewAppointmentRatingsTab(),
                      ViewAppointmentTimelineTab(),
                      ViewAppointmentNotesTab(),
                    ][_currentIndex],
                  ),
                ),
              ],
            ),
          ),

          Container(

            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            decoration: BoxDecoration(
              boxShadow: [BoxShadow(
                color: getDividerColor(context),
                offset: Offset(0,-1),
                spreadRadius: 1,
                blurRadius: 15

              )],
              color: getCardColor(context)
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("total".tr(),style: TextStyle(color: getTextColor(context),fontSize: 22,fontWeight: FontWeight.bold)),
                    Text("${"SAR ${double.tryParse(service?.price??"0")?.toStringAsFixed(2)??""}"} (${getDurationText(Duration(minutes: service?.duration??0))})",style: TextStyle(color: getTextColor(context),fontSize: 20,fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(formatSecondsToDateTimeString(appointment.startsAt??0),style: TextStyle(color: getTextColor(context),fontSize: 14,fontWeight: FontWeight.w400,),
                      textDirection: leftToRightDirection,),
                    SizedBox(width: 30,),
                    Expanded(child: Text(customer?.firstName??"",style: TextStyle(color: getTextColor(context),fontSize: 14,fontWeight: FontWeight.w400,),maxLines: 1,overflow: TextOverflow.ellipsis,textAlign: TextAlign.end,)),
                  ],
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                        //  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>TeamMemberSchedule()));
                        },
                        style: TextButton.styleFrom(

                          elevation: 5,

                        ),
                        child: Text('cancel'.tr(),style: TextStyle(fontSize: 18,color: getCardColor(context))),
                      ),
                    ),
                    SizedBox(width: 5,),
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                          showMoreSheet();
                        },
                        style: TextButton.styleFrom(

                            elevation: 5,
                            backgroundColor: primaryColor

                        ),
                        child: Text('...',style: TextStyle(fontSize: 18,color: getCardColor(context))),
                      ),
                    ),

                    SizedBox(width: 5,),
                    Expanded(
                      child: TextButton(
                        onPressed: () async {
                         // Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>TeamMemberSchedule()));
                          await Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>NewAppointmentScreen(appointmentModel: widget.appointment,)));

                        },
                        style: TextButton.styleFrom(

                            elevation: 5,
                            backgroundColor: Colors.green

                        ),
                        child:  Text('edit'.tr(),style: TextStyle(fontSize: 18,color: getCardColor(context))),
                      ),
                    ),


                  ],
                ),

                SizedBox(height: 5,),
              ],
            ),
          ),

        ],
      ),
    );
  }

  Widget _buildTab(int index, String text, {double width = 100, BorderRadius? borderRadius}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: Container(
        width: width,
        height: 40,
        margin: EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: _currentIndex == index ? black : Colors.transparent,
          borderRadius: borderRadius,
          border: Border.all(
            color: _currentIndex == index ? black : getDividerColor(context),
            width: 1,
            strokeAlign: BorderSide.strokeAlignInside,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _currentIndex == index ? getCardColor(context) : black,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  void showMoreSheet(){
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text('viewReceipt'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ViewAppointmentReceipt(appointment: widget.appointment,)));
              },
            ),
            CupertinoActionSheetAction(
              child: Text('editPayment'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ViewAppointmentPaymentInfo(appointment: widget.appointment,)));
              },
            ),

            CupertinoActionSheetAction(
              child: Text('completePayment'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SwipeableCompleteSheet();
                  },
                );
              },
            ),
            CupertinoActionSheetAction(
              child: Text('createPaymentLink2'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {

                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>CreatePaymentLink()));

              },
            ),
            CupertinoActionSheetAction(
              child: Text('changeBookingStatus'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('delete'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                Navigator.of(context).pop();
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SwipeableButtonSheet();
                  },
                );
              },
            ),


          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('close'.tr(),style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }

}
