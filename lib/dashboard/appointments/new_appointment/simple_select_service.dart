import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/widgets/black_elevated_button.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class SimpleSelectService extends StatefulWidget {
  List<ServiceModel>? services;

  SimpleSelectService(
      {super.key,
        this.services,
      });

  @override
  State<SimpleSelectService> createState() => _SimpleSelectServiceState();
}

class _SimpleSelectServiceState extends State<SimpleSelectService> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  ServiceModel? selectedService;

  @override
  void initState() {


    super.initState();
  }



  @override
  Widget build(BuildContext context) {

    return  Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
        body: SafeArea(
            child:
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Stack(
                children: [
                  SizedBox.expand(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 15,
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'services'.tr(),
                                  style: appFont(context,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: getTextColor(context)),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Icon(Icons.close, color: getIconColor(context), size: 28),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(
                              "pleaseSelectService".tr(),
                              style: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                              textAlign: TextAlign.start,
                            ),
                          ),



                          Divider(),

                          SizedBox(
                            height: 5,
                          ),

                          if (widget.services != null)
                            if (widget.services!.isNotEmpty)
                              ...widget.services!.map((e) {
                                bool contains = selectedService?.id == e.id;

                                return Column(
                                  children: [
                                    Row(
                                      children: [
                                        Checkbox(
                                            value: contains,
                                            onChanged: (val) {
                                              if (val == true) {

                                                selectedService=e;
                                                setState(() {});
                                              } else {
                                                selectedService = null;
                                                setState(() {

                                                });
                                              }
                                            }),

                                        CircularAvatar(radius: 30,url: e.image,),
                                        SizedBox(
                                          width: 15,
                                        ),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text(
                                                e.name ?? "",
                                                style: appFont(context,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: getTextColor(context)),
                                                textAlign: TextAlign.start,
                                              ),
                                              Text(
                                                getDurationText(Duration(minutes: e.duration??0)),
                                                style: appFont(context,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color:
                                                    getTextColor(context).withOpacity(0.7)),
                                                textAlign: TextAlign.start,
                                              ),
                                              Text(
                                                "${double.parse(e.price??0.0.toString()).toStringAsFixed(2)} SAR",
                                                style: appFont(context,
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w400,
                                                    color:
                                                    getTextColor(context).withOpacity(0.7)),
                                                textAlign: TextAlign.start,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Divider(),
                                    SizedBox(
                                      height: 5,
                                    ),
                                  ],
                                );
                              }),


                          SizedBox(
                            height: 70,
                          ),

                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(

                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: SizedBox(
                        height: 50,
                        width: double.infinity,
                        child: BlackElevatedButton(
                          onPressed: () async {
                            Navigator.of(context).pop(selectedService);
                          },
                          /*style: TextButton.styleFrom(
                      elevation: 5,
                    ),*/
                          text: "save".tr(), icon: null,
                        ),
                      ),
                    ),
                  ),

                ],
              ),
            )
        ));
  }
}

