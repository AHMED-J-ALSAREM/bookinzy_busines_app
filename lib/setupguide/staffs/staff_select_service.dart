import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/service_staff_model.dart';
import 'package:bookinzy/widgets/black_elevated_button.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/message_sheet.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class StaffSelectService extends StatefulWidget {
  List<ServiceModel>? services;
  List<ServiceStaffModel> serviceStaffs;

  StaffSelectService(
      {super.key,
        this.services,
        required this.serviceStaffs,
      });

  @override
  State<StaffSelectService> createState() => _StaffSelectServiceState();
}

class _StaffSelectServiceState extends State<StaffSelectService> {
  final scaffoldKey = GlobalKey<ScaffoldState>();


  bool selectAll = false;
  List<ServiceStaffModel> serviceStaffs=[];

  @override
  void initState() {

    setData();
    super.initState();
  }
  void setData(){
    serviceStaffs = widget.serviceStaffs;
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {

    return  Scaffold(
      key: scaffoldKey,
      backgroundColor: evenLightPurple,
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
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Text(
                      'services'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: textDarkBlue),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Align(
                    alignment: AlignmentDirectional(-1.00, 0.00),
                    child: Text(
                      "selectSpecificServices".tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                          color: textDarkBlue),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  SizedBox(
                    height: 0,
                  ),
                  if (widget.services != null)
                    if (widget.services!.isNotEmpty)
                      Row(
                        children: [
                          Checkbox(value: widget.services!.length==widget.serviceStaffs.length, onChanged: (val) {
                            if(val??false){

                              for (var element2 in widget.services!) {
                                if(widget.serviceStaffs.any((element) => element.serviceId==element2.id)){

                                }else{
                                  ServiceStaffModel ser =
                                  ServiceStaffModel(serviceId: element2.id);

                                  serviceStaffs.add(ser);
                                  setState(() {});

                                }
                              }

                            }else{
                              serviceStaffs.clear();
                              setState(() {});

                            }

                          }),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'selectAll'.tr(),
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: textDarkBlue),
                            textAlign: TextAlign.start,
                          )
                        ],
                      ),
                  SizedBox(
                    height: 0,
                  ),


                  Divider(),

                  SizedBox(
                    height: 5,
                  ),

                  if (widget.services != null)
                    if (widget.services!.isNotEmpty)
                      ...widget.services!.map((e) {
                        ServiceStaffModel? ser;
                        if (widget.serviceStaffs
                            .any((element) => element.serviceId == e.id)) {
                          ser = widget.serviceStaffs
                              .firstWhere((element) => element.serviceId == e.id);
                        }

                        return Column(
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                    value: ser != null,
                                    onChanged: (val) {
                                      if (val == true) {
                                        ServiceStaffModel ser =
                                        ServiceStaffModel(serviceId: e.id);

                                        serviceStaffs.add(ser);
                                        setState(() {});
                                      } else {

                                        if (ser != null) {
                                          serviceStaffs.remove(ser);
                                          setState(() {});

                                        }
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
                                        style: TextStyle(fontFamily: "ReadexPro",
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: textDarkBlue),
                                        textAlign: TextAlign.start,
                                      ),
                                      Text(
                                         getDurationText(Duration(minutes: e.duration??0)),
                                        style: TextStyle(fontFamily: "ReadexPro",
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                            textDarkBlue.withOpacity(0.7)),
                                        textAlign: TextAlign.start,
                                      ),
                                      Text(
                                        "${double.parse(e.price??0.0.toString()).toStringAsFixed(2)} SAR",
                                        style: TextStyle(fontFamily: "ReadexPro",
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            color:
                                            textDarkBlue.withOpacity(0.7)),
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
                            if (ser != null)
                              Column(
                                children: [
                                  Row(
                                    children: [
                                      Switch(
                                          value: ser.price != null,
                                          onChanged: (val) {
                                            if (val) {
                                              ser!.price = "";
                                            } else {
                                              ser!.price = null;
                                            }
                                            serviceStaffs[serviceStaffs.indexOf(ser)] = ser;
                                            setState(() {

                                            });

                                          }),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text(
                                        'specificPrice'.tr(),
                                        style: TextStyle(fontFamily: "ReadexPro",
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: textDarkBlue),
                                        textAlign: TextAlign.start,
                                      )
                                    ],
                                  ),
                                  if (ser.price != null)
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Align(
                                          alignment: AlignmentDirectional(-1.00, 0.00),
                                          child: Text(
                                            "price".tr(),
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: textDarkBlue),
                                          ),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),

                                        SizedBox(
                                          height: 50,
                                          child:   NormalTextField(  controller:
                                          ser.priceController,  onChanged: (tt) {
                                            ser!.price = tt;

                                            serviceStaffs[
                                            serviceStaffs.indexOf(ser)] = ser;
                                            setState(() {});


                                          },
                                            obscureText: false,
                                            keyboardType: TextInputType
                                                .numberWithOptions(
                                                signed: true),
                                            hintText: '0.00',),
                                        ),
                                        SizedBox(
                                          height: 10,
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Align(
                                              alignment:
                                              AlignmentDirectional(-1.00, 0.00),
                                              child: Text(
                                                "deposit".tr(),
                                                style: TextStyle(fontFamily: "ReadexPro",
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                    color: textDarkBlue),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                            SizedBox(
                                              height: 50,
                                              child: Row(
                                                children: [

                                                  Expanded(
                                                    child:  NormalTextField(
                                                      controller: ser.depositController,   keyboardType: TextInputType
                                                        .numberWithOptions(
                                                        signed: true),  onChanged: (dep) {
                                                      ser!.deposit = dep;
                                                      serviceStaffs[
                                                      serviceStaffs
                                                          .indexOf(ser)] = ser;
                                                      setState(() {});


                                                    },
                                                      hintText: '0',
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Container(
                                                      height: 50,
                                                      padding: EdgeInsets.only(
                                                          left: 10, bottom: 5),
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(6)),
                                                          border: Border.all(
                                                            color: primaryColor,
                                                            width: 0.6,
                                                          ),
                                                          color: Colors.white),
                                                      child: DropdownButton<String>(
                                                        items: ["percent", "SAR"]
                                                            .map(
                                                                (e) => DropdownMenuItem(
                                                              value: e,
                                                              child: Text(e=="percent"?"%":e),
                                                            ))
                                                            .toList(),
                                                        isExpanded: true,
                                                        hint: Text("choose".tr()),
                                                        value: ser.depositType,
                                                        underline: SizedBox.shrink(),
                                                        padding:
                                                        EdgeInsets.only(top: 5),
                                                        style: TextStyle(fontFamily: "ReadexPro",
                                                            fontSize: 16,
                                                            fontWeight:
                                                            FontWeight.normal,
                                                            color: textDarkBlue),
                                                        onChanged: (String? value) {
                                                          ser!.depositType = value??"percent";

                                                          serviceStaffs[
                                                          serviceStaffs
                                                              .indexOf(ser)] = ser;
                                                          setState(() {});


                                                        },
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                ],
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
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: BlackElevatedButton(
                    onPressed: () async {
                      for(var element in serviceStaffs){
                        if(element.depositType=="SAR"){
                          if((double.parse(element.price??"0"))<(double.parse(element.deposit??"0"))){

                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return  DefaultMessageSheet(message: "staffDepositError".tr());
                              },
                            );

                            setState(() {

                            });
                            return;
                          }
                        }
                        if(element.depositType=="percent"){
                          if(double.parse(element.deposit??"0.0")>100){

                            showModalBottomSheet(
                              context: context,
                              builder: (context) {
                                return  DefaultMessageSheet(message: "staffDepositError".tr());
                              },
                            );

                            setState(() {

                            });
                            return;
                          }
                        }
                      }
                      Navigator.of(context).pop(serviceStaffs);
                    },
                    /*style: TextButton.styleFrom(
                      elevation: 5,
                    ),*/
                    text: "done".tr(), icon: null,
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

