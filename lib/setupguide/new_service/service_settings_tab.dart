import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ServiceSettingsTab extends StatefulWidget {
  const ServiceSettingsTab({super.key});

  @override
  State<ServiceSettingsTab> createState() => _ServiceSettingsTabState();
}

class _ServiceSettingsTabState extends State<ServiceSettingsTab> {


  bool visibleToStaff=false;
  bool paymentMethods=false;

  String? paymentMethod;

  List<String> paymentList = [];

  Duration? _selectedTimeSlot;

  final List<Duration> _timeSlot = [
    Duration(minutes: 1),
    Duration(minutes: 2),
    Duration(minutes: 3),
    Duration(minutes: 4),
    Duration(minutes: 5),
    Duration(minutes: 10),
    Duration(minutes: 12),
    Duration(minutes: 15),
    Duration(minutes: 20),
    Duration(minutes: 25),
    Duration(minutes: 30),
    Duration(minutes: 35),
    Duration(minutes: 40),
    Duration(minutes: 45),
    Duration(minutes: 50),
    Duration(minutes: 55),
    Duration(hours: 1),
    Duration(hours: 1, minutes: 30),
    Duration(hours: 2),
    Duration(hours: 2, minutes: 30),
    Duration(hours: 3),
    Duration(hours: 3, minutes: 30),
    Duration(hours: 4),
    Duration(hours: 4, minutes: 30),
    Duration(hours: 5),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Row(
            children: [
              Switch(
                  value: visibleToStaff,
                  onChanged: (val) {
                    setState(() {
                      visibleToStaff = val;
                    });
                  }),
              SizedBox(
                width: 10,
              ),
              Text(
                'onlyVisibleToStaff'.tr(),
                style: TextStyle(fontFamily: "ReadexPro",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textDarkBlue),
                textAlign: TextAlign.start,
              )
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Switch(
                  value: paymentMethods,
                  onChanged: (val) {
                    setState(() {
                      paymentMethods = val;
                    });
                  }),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Text(
                  'setServiceSpecificPaymentMethods'.tr(),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textDarkBlue),
                  textAlign: TextAlign.start,
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          if(paymentMethods)
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                Text(
                  "paymentMethods".tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 5),
                Wrap(
                    direction: Axis.horizontal,

                    children: [...paymentList.map<Widget>((String item) {
                  return Container(
                    padding: const EdgeInsets.all(6.0),
                    margin: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(

                      color: primaryColor.withOpacity(0.15),
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item,
                          style: TextStyle(fontSize: 17, color: textDarkBlue),
                        ),
                        GestureDetector(
                          onTap: (){
                            paymentList.remove(item);
                            setState(() {

                            });
                          },
                          child: Icon(Icons.close,size: 20,),
                        )
                      ],
                    ),
                  );
                }),DropdownButton<String>(
                      value: paymentMethod,
                      hint: Text("Select"),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          if(!paymentList.contains(newValue)){
                            setState(() {
                              paymentList.add(newValue);
                            });}
                        }
                      },
                      items: ["Local","Gift Card","Paypal","Credit Card","Mollie","Square"]
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      })
                          .toList(),

                    ),]),
                SizedBox(height: 25),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "minimumTimeRequirement".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 10, bottom: 5),
                  decoration: BoxDecoration(
                      borderRadius:
                      BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color: primaryColor,
                        width: 0.6,
                      ),
                      color: Colors.white),
                  child: DropdownButton<Duration>(
                    items: _timeSlot
                        .map((e) => DropdownMenuItem(
                      value: e,
                      child: Text(getDurationText(e)),
                    ))
                        .toList(),
                    isExpanded: true,
                    hint: Text("choose".tr()),
                    value: _selectedTimeSlot,
                    underline: SizedBox.shrink(),
                    padding: EdgeInsets.only(top: 5),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                    onChanged: (Duration? value) {
                      setState(() {
                        _selectedTimeSlot = value;
                      });
                    },
                  ),
                ),
                SizedBox(
                  height: 10,
                ),

              ],
            ),

          SizedBox(
            height: 20,
          ),

          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "deleteService".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: SizedBox(
              width: 120,
              child: TextButton(
                onPressed: () async {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return SwipeableButtonSheet();
                    },
                  );
                },
                style: TextButton.styleFrom(

                    elevation: 5,
                    backgroundColor: Colors.red

                ),
                child: Text('delete'.tr(),style: TextStyle(fontSize: 18,color: Colors.white)),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text("deleteWarning".tr()),
          ),
        ],
      ),
    );
  }
}
