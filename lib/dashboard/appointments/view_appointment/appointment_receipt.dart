
import 'package:bookinzy/api/appointments/appointment_extras/get_appointment_extra_api.dart';
import 'package:bookinzy/api/appointments/appointment_prices/get_appointment_prices_api.dart';
import 'package:bookinzy/api/services/extra/get_service_extra.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/view_appointment_invoices_tab.dart';
import 'package:bookinzy/enums/payment_status_enum.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/tools/share_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class ViewAppointmentReceipt extends StatefulWidget {
  AppointmentModel appointment;


  ViewAppointmentReceipt(
      {super.key, required this.appointment});


  @override
  _ViewAppointmentReceiptState createState() => _ViewAppointmentReceiptState();
}

class _ViewAppointmentReceiptState extends State<ViewAppointmentReceipt> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final int _currentIndex = 0;

  bool checkboxValue = false;

  final GlobalKey _globalKey = GlobalKey();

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
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppointmentModel appointment = widget.appointment;
    final appointmentProvider = Provider.of<AppointmentProvider>(context);
    String? servicePrice = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "service_price")
        .firstOrNull
        ?.price;
    String? serviceExtra = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "service_extra")
        .firstOrNull
        ?.price;
    String? discount = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "discount")
        .firstOrNull
        ?.price;
    String? tax = appointmentProvider.appointmentPrices
        ?.where((element) => element.uniqueKey == "tax-1")
        .firstOrNull
        ?.price;

    double total = (double.tryParse(servicePrice ?? "") ?? 0.00) +
        (double.tryParse(serviceExtra ?? "") ?? 0.00) -
        (double.tryParse(discount ?? "") ?? 0.00);
    double totalWithTax = total + (double.tryParse(tax ?? "") ?? 0.00);
    double paidAmount =
    (double.tryParse(appointment.paidAmount ?? "0.00") ?? 0.00);
    double dueAmount = (totalWithTax -
        (double.tryParse(appointment.paidAmount ?? "0.00") ?? 0.00));

    PaymentStatus? paymentStatusExtension =
    PaymentStatusExtension.fromString(appointment.paymentStatus);

    ServiceModel? service = appointmentProvider.services
        .where((element) => element.id == appointment.serviceId)
        .firstOrNull;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.grey,
      body: Center(
        child: Container(
          color: getCardColor(context),
          child: Column(

            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RepaintBoundary(

                key: _globalKey,
                child: Container(
                  color: getCardColor(context),
                  padding: EdgeInsets.all(15),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(color: primaryColor),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 15,
                              height: 28,
                            ),
                            Text(
                              "appointmentInvoice".tr(args: [widget.appointment.id.toString()]),
                              style: appFont(context,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: getCardColor(context)),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                              flex: 2,
                              child: Text(
                                "#",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                          Expanded(
                              flex: 12,
                              child: Text(
                                "items".tr(),
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                          Expanded(
                            flex: 3,
                            child: Text("quantity".tr()),
                          ),
                          Expanded(
                              flex: 4,
                              child: Text(
                                "price".tr(),
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                        ],
                      ),
                      Divider(),
                      Row(
                        children: [
                          Expanded(
                              flex: 2,
                              child: Text(
                                "1",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                          Expanded(
                              flex: 12,
                              child: Text(
                                service?.name ?? "",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                          Expanded(
                            flex: 3,
                            child: Text("1"),
                          ),
                          Expanded(
                              flex: 4,
                              child: Text(
                                double.tryParse(servicePrice??"0.00")?.toStringAsFixed(2) ?? "",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 13),
                              )),
                        ],
                      ),
                      SizedBox(height: 8),
                      //(appointmentProvider.appointmentExtras!.asMap().map((key, value) => null)
                      appointmentProvider.appointmentExtras != null
                          ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: (appointmentProvider.appointmentExtras!
                            .asMap()
                            .map((key, value) {
                          ServiceExtraModel? serviceExtra =
                              appointmentProvider.serviceExtras
                                  ?.where((element) =>
                              element.id == value.extraId)
                                  .toList()
                                  .firstOrNull;

                          return MapEntry(
                              key,
                              AppointmentExtraInvoiceItem(
                                  appointmentExtra: value,
                                  serviceExtra: serviceExtra,
                                  index: key + 2));
                        })
                            .values
                            .toList()),
                      )
                          : SizedBox.shrink(),

                      /* Row(
                            children: [
                              Expanded(
                                  flex: 2,
                                  child: Text(
                                    "3",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500, fontSize: 13),
                                  )),
                              Expanded(
                                  flex: 12,
                                  child: Text(
                                    "Set-up",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500, fontSize: 13),
                                  )),
                              Expanded(
                                flex: 3,
                                child: Text("1"),
                              ),
                              Expanded(
                                  flex: 4,
                                  child: Text(
                                    "0.00",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500, fontSize: 13),
                                  )),
                            ],
                          ),*/
                      Divider(),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "servicePrice".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                                Text(
                                  double.tryParse(servicePrice??"")?.toStringAsFixed(2)??"0.00",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "extraPrice".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                                Text(
                                  double.tryParse(serviceExtra??"")?.toStringAsFixed(2)??"0.00",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),

                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [

                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  "taxAndVat".tr(),
                                  style: TextStyle(fontSize: 13),
                                ),
                                Spacer(),
                                Text(
                                  double.tryParse(tax??"")?.toStringAsFixed(2)??"0.00",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  "",
                                  style: TextStyle(fontSize: 13),
                                ),
                                Spacer(),
                                Text(
                                  "",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "discount".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                                Text(
                                  double.tryParse(discount??"")?.toStringAsFixed(2)??"0.00",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  "currency".tr(),
                                  style: TextStyle(fontSize: 13),
                                ),
                                Spacer(),
                                Text(
                                  "SAR",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 10),
                      Divider(height: 0.5),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "totalAmount".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                                Text(
                                  total.toStringAsFixed(2),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          if(paymentStatusExtension!=null)
                            Expanded(
                              child: Row(
                                children: [
                                  Text(
                                    "status1".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                  Spacer(),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 8),
                                    decoration: BoxDecoration(color: paymentStatusExtension.color),
                                    child: Column(
                                      children: [
                                        Text(
                                          paymentStatusExtension.displayName,
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: getCardColor(context),
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "totalAmount".tr(),
                                        style: TextStyle(fontSize: 13),
                                      ),
                                      Text(
                                        "inclTaxAndVat".tr(),
                                        style: TextStyle(fontSize: 8),
                                      ),
                                    ],
                                  ),
                                ),
                                Text(
                                  totalWithTax.toStringAsFixed(2),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500, fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Spacer()
                        ],
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "dueAmount".tr(),
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                                Text(
                                  dueAmount.toStringAsFixed(2),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: Colors.red),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Row(
                              children: [
                                Text(
                                  "paidAmount".tr(),
                                  style: TextStyle(fontSize: 13),
                                ),
                                Spacer(),
                                Text(
                                  paidAmount.toStringAsFixed(2),
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: Colors.green),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Divider(),

                    ],
                  ),
                ),
              ),

              Container(
                height: 50,
                padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 10),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 4),
                        child: TextButton(
                          onPressed: () async {
                            captureAndShareWidget(_globalKey,widget.appointment);
                          },
                          style: TextButton.styleFrom(
                            elevation: 5,
                            padding: EdgeInsets.zero,
                            backgroundColor: Colors.green,
                          ),
                          child: Text('shareInvoiceButton'.tr(),
                              style: TextStyle(fontSize: 14,color: getCardColor(context))),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 4),
                        child: TextButton(
                          onPressed: () async {
                            printWidget(_globalKey,widget.appointment);
                          },
                          style: TextButton.styleFrom(
                              elevation: 5,
                              padding: EdgeInsets.zero,
                              backgroundColor: getCardColor(context),
                              side: BorderSide(color: Colors.grey)),
                          child: Text('printReceiptButton'.tr(),
                              style: TextStyle(
                                  fontSize: 14, color: Colors.black)),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding:
                        const EdgeInsets.symmetric(horizontal: 4),
                        child: TextButton(
                          onPressed: () async {
                            captureAndSaveWidget(_globalKey,widget.appointment);

                          },
                          style: TextButton.styleFrom(
                              elevation: 5,
                              padding: EdgeInsets.zero,
                              backgroundColor: primaryColor),
                          child: Text('downloadButton'.tr(),
                              style: TextStyle(fontSize: 14,color: getCardColor(context))),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(),

            ],
          ),
        ),
      ),
    );
  }

}
