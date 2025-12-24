import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_staff_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/setupguide/staffs/add_staff_screen.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ServiceTeamTab extends StatefulWidget {
  List<StaffModel>? staffs;
  List<ServiceStaffModel> serviceStaffs;
  Null Function(List<ServiceStaffModel> ss) updateServiceStaffList;
  Function() getAllStaff;

  ServiceTeamTab(
      {super.key,
      this.staffs,
      required this.serviceStaffs,
      required this.updateServiceStaffList,
      required this.getAllStaff
      });

  @override
  State<ServiceTeamTab> createState() => _ServiceTeamTabState();
}

class _ServiceTeamTabState extends State<ServiceTeamTab> {

  bool selectAll = false;

  @override
  Widget build(BuildContext context) {
    List<ServiceStaffModel> serviceStaffList = widget.serviceStaffs;

    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              'team'.tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: AlignmentDirectional(0.00, 0.00),
            child: Text(
              "assign_team".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              textAlign: TextAlign.start,
            ),
          ),
          SizedBox(
            height: 10,
          ),
          if (widget.staffs != null)
            if (widget.staffs!.isNotEmpty)
              Row(
                children: [
                  Checkbox(value: widget.staffs!.length==widget.serviceStaffs.length, onChanged: (val) {
                    if(val??false){

                        for (var element2 in widget.staffs!) {
                          if(widget.serviceStaffs.any((element) => element.staffId==element2.id)){

                          }else{
                            ServiceStaffModel ser =
                            ServiceStaffModel(staffId: element2.id);

                            serviceStaffList.add(ser);

                          }
                        }
                      widget.updateServiceStaffList(serviceStaffList);
                    }else{
                      serviceStaffList.clear();
                      widget.updateServiceStaffList(serviceStaffList);

                    }

                  }),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'select_all'.tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                    textAlign: TextAlign.start,
                  )
                ],
              ),
          SizedBox(
            height: 10,
          ),


          Divider(),

          SizedBox(
            height: 5,
          ),

          if (widget.staffs != null)
            if (widget.staffs!.isNotEmpty)
              ...widget.staffs!.map((e) {
                ServiceStaffModel? ser;
                if (widget.serviceStaffs
                    .any((element) => element.staffId == e.id)) {
                  ser = widget.serviceStaffs
                      .firstWhere((element) => element.staffId == e.id);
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
                                    ServiceStaffModel(staffId: e.id);

                                serviceStaffList.add(ser);
                                widget.updateServiceStaffList(serviceStaffList);
                                setState(() {});
                              } else {
                                print("FALSE");

                                if (ser != null) {
                                  serviceStaffList.remove(ser);
                                  widget
                                      .updateServiceStaffList(serviceStaffList);
                                }
                              }
                            }),
                        CircularAvatar(radius: 30,url: e.profileImage,),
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
                                e.email ?? "",
                                style: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color:
                                    textDarkBlue.withOpacity(0.7)),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                e.phoneNumber ?? "",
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
                                    serviceStaffList[
                                        serviceStaffList.indexOf(ser)] = ser;
                                    widget.updateServiceStaffList(
                                        serviceStaffList);
                                  }),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                'specific_price'.tr(),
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
                                  child: NormalTextField(
                                    controller:
                                    ser.priceController,
                                    hintText: '0.00',keyboardType: TextInputType
                                      .numberWithOptions(
                                      signed: true),
                                    onChanged: (tt) {
                                      ser!.price = tt;

                                      serviceStaffList[
                                      serviceStaffList.indexOf(ser)] = ser;
                                      widget.updateServiceStaffList(
                                          serviceStaffList);
                                    },
                                  ),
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
                                            child: NormalTextField(
                                              controller:
                                              ser.depositController,
                                              hintText: '0.00',keyboardType: TextInputType
                                                .numberWithOptions(
                                                signed: true),
                                              onChanged: (dep) {
                                                ser!.deposit = dep;
                                                serviceStaffList[
                                                serviceStaffList
                                                    .indexOf(ser)] = ser;
                                                widget.updateServiceStaffList(
                                                    serviceStaffList);
                                              },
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

                                                  serviceStaffList[
                                                      serviceStaffList
                                                          .indexOf(ser)] = ser;
                                                  widget.updateServiceStaffList(
                                                      serviceStaffList);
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

          GestureDetector(
            onTap: () async {
              bool? cv = await Navigator.of(context).push(CupertinoPageRoute(
                  builder: (context) => AddStaffScreen(
                    isFromService: true,
                  )));
              if (cv == true) {
                widget.getAllStaff();
              }
            /*  Navigator.of(context).push(
                  CupertinoPageRoute(builder: (context) => AddClientScreen()));*/
            },
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                    height: 25,
                    width: 25,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle, color: Colors.black26),
                    child: Center(
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 25,
                      ),
                    )),
                SizedBox(
                  width: 5,
                ),
                Text(
                  "add_new".tr(),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey),
                  textAlign: TextAlign.start,
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}


class ServiceTeamItem extends StatefulWidget {
  const ServiceTeamItem({super.key});

  @override
  State<ServiceTeamItem> createState() => _ServiceTeamItemState();
}

class _ServiceTeamItemState extends State<ServiceTeamItem> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}

