import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_payment_info.dart';
import 'package:bookinzy/dashboard/appointments/view_appointment/appointment_receipt.dart';
import 'package:bookinzy/enums/payment_status_enum.dart';
import 'package:bookinzy/models/appointment_model.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/payment_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class PaymentInfoSheet extends StatelessWidget {
  LocationModel? location;
  ServiceModel? service;
  StaffModel? staff;
  CustomerModel? customer;
  PaymentModel paymentModel;

  PaymentInfoSheet({super.key, this.location, this.service, this.staff, CustomerModel? customer, required this.paymentModel});

  @override
  Widget build(BuildContext context) {

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.5,
      maxChildSize: 0.8,
      minChildSize: 0.5,
      builder: (context, controller) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, -4),
              ),
            ],
          ),
          padding: EdgeInsets.all(16),
          child: SingleChildScrollView(
            controller: controller,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 16),
                _buildInfoRow(),
                Divider(thickness: 1),
                _buildCustomerSection(),
                SizedBox(height: 12),
                _buildPaymentDetailsCard(),
                SizedBox(height: 24),
                _buildActionButtons(context),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Icon(Icons.payment, size: 24, color: primaryColor),
        SizedBox(width: 8),
        Text('Payment info', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Spacer(),
        CloseButton(),
      ],
    );
  }

  Widget _buildInfoRow() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _infoTile('Staff:', staff?.name??"",null),
            _infoTile('Location:', location?.name??"",null),
          ],
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _infoTile('Service:', service?.name??"",null),
            _infoTile('Date, time:', formatSecondsToDateTimeString(paymentModel.startsAt ?? 0),null),
          ],
        ),
      ],
    );
  }

  Widget _infoTile(String label, String value,Color? color) {
    return Expanded(
      child: RichText(
        text: TextSpan(
          text: '$label ',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
          children: [
            TextSpan(
              text: value,
              style: TextStyle(color: color??textDarkBlue, fontWeight: FontWeight.normal),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerSection() {

    PaymentStatus? paymentStatusExtension =
    PaymentStatusExtension.fromString(paymentModel.paymentStatus);
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [

          SizedBox(width: 12),
          Text("${customer?.firstName??"Guest"} ${customer?.lastName??""}", style: TextStyle(fontWeight: FontWeight.w500)),
          Spacer(),
          Text(paymentModel.paymentMethod),
          SizedBox(width: 8),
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
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentDetailsCard() {


    String? servicePrice = paymentModel.prices
        .where((element) => element.uniqueKey == "service_price")
        .firstOrNull
        ?.price;
    String? serviceExtra = paymentModel.prices
        .where((element) => element.uniqueKey == "service_extra")
        .firstOrNull
        ?.price;
    String? discount = paymentModel.prices
        .where((element) => element.uniqueKey == "discount")
        .firstOrNull
        ?.price;
    String? tax = paymentModel.prices
        .where((element) => element.uniqueKey == "tax-1")
        .firstOrNull
        ?.price;

    double total = (double.tryParse(servicePrice ?? "") ?? 0.00) +
        (double.tryParse(serviceExtra ?? "") ?? 0.00) -
        (double.tryParse(discount ?? "") ?? 0.00);
    double totalWithTax = total + (double.tryParse(tax ?? "") ?? 0.00);
    double paidAmount =
    (double.tryParse(paymentModel.paidAmount ?? "0.00") ?? 0.00);
    double dueAmount = (totalWithTax -
        (double.tryParse(paymentModel.paidAmount ?? "0.00") ?? 0.00));


    TextStyle label = TextStyle(fontSize: 14, color: Colors.black87);
    TextStyle value = TextStyle(fontSize: 14, fontWeight: FontWeight.w500);

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Payment details', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            if(servicePrice!=null)
            _paymentRow('Service price', double.tryParse(servicePrice??"0.00")?.toStringAsFixed(2) ?? "0.00"),
            if(serviceExtra!=null)
            _paymentRow('Extra Service price',double.tryParse(serviceExtra??"0.00")?.toStringAsFixed(2) ?? "0.00"),
            if(discount!=null)
            _paymentRow('Discount', double.tryParse(discount??"0.00")?.toStringAsFixed(2) ?? ""),
            if(tax!=null)
            _paymentRow('Tax', double.tryParse(tax??"0.00")?.toStringAsFixed(2) ?? ""),
            Divider(),
            _paymentRow('Total', totalWithTax.toStringAsFixed(2)),
            _paymentRow('Paid', paidAmount.toStringAsFixed(2), valueColor: Colors.green),
            _paymentRow('Due',dueAmount.toStringAsFixed(2), valueColor: Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _paymentRow(String label, String amount, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(amount, style: TextStyle(color: valueColor ?? Colors.black)),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {

    return
      Container(
        height: 50,
        padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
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
                    elevation: 5,
                    padding: EdgeInsets.zero,
                    backgroundColor: Colors.green,
                  ),
                  child: Text('complete'.tr(),
                      style: TextStyle(fontSize: 14, color: Colors.white)),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TextButton(
                  onPressed: () async {
                    Navigator.of(context).push(CupertinoPageRoute(
                        builder: (context) => ViewAppointmentPaymentInfo(
                          appointment: AppointmentModel.fromJson(paymentModel.toJson()),
                        )));
                  },
                  style: TextButton.styleFrom(
                      elevation: 5,
                      padding: EdgeInsets.zero,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.grey)),
                  child: Text('edit'.tr(),
                      style: TextStyle(fontSize: 14, color: Colors.black)),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TextButton(
                  onPressed: () async {
                    Navigator.of(context).push(CupertinoPageRoute(
                        builder: (context) => ViewAppointmentReceipt(
                            appointment: AppointmentModel.fromJson(paymentModel.toJson()))));
                  },
                  style: TextButton.styleFrom(
                      elevation: 5,
                      padding: EdgeInsets.zero,
                      backgroundColor: primaryColor),
                  child: Text('viewReceipt'.tr(),
                      style: TextStyle(fontSize: 14, color: Colors.white)),
                ),
              ),
            ),
          ],
        ),
      );

    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Text('COMPLETE PAYMENT'),
          ),
        ),
        SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          child: Text('EDIT'),
        ),
        SizedBox(width: 8),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          child: Text('CANCEL'),
        ),
      ],
    );
  }
}
