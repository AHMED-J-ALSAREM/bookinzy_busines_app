import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:bookinzy/setupguide/new_service/new_extra_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ServiceExtraTab extends StatefulWidget {
  BuildContext context;
  Null Function(List<ServiceExtraModel> ss) updateServiceExtrasList;
  List<ServiceExtraModel> serviceExtras;
  ServiceExtraTab( {super.key,required this.context, required this.updateServiceExtrasList, required this.serviceExtras});

  @override
  State<ServiceExtraTab> createState() => _ServiceExtraTabState();
}

class _ServiceExtraTabState extends State<ServiceExtraTab> {


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(child: Column(
            children: [
              SizedBox(
                height: 15,
              ),
              ...widget.serviceExtras.map((e) {
                return Container(
                  padding: EdgeInsets.only(top: 5,left: 20,right: 10,bottom: 5),
                  margin: EdgeInsets.only(left: 1,right: 1,top: 15,bottom: 15),
                  decoration: BoxDecoration(
                      border: Border.all(color: Colors.black12,width: 1,style: BorderStyle.solid),
                      borderRadius: BorderRadius.circular(6)

                  ),
                  child:  Column(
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
                                Text(

                                  e.name??"",
                                  style: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: textDarkBlue),
                                ),
                                Row(
                                  children: [
                                    Text(

                                      "duration".tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey),
                                    ),
                                    Text(

                                      ' 30m',
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: textDarkBlue),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(

                                      "price".tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey),
                                    ),
                                    Text(

                                      ' 20',
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: textDarkBlue),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(

                                      "minQuantity".tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey),
                                    ),
                                    Text(

                                      ' 1',
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: textDarkBlue),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(

                                      "maxQuantity".tr(),
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey),
                                    ),
                                    Text(

                                      ' 5',
                                      style: TextStyle(fontFamily: "ReadexPro",
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: textDarkBlue),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 10,),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Column(
                                children: [
                                  Icon(Icons.av_timer,size: 20,color: Colors.black45,),
                                  Text("2",style: TextStyle(fontSize: 12),)
                                ],
                              ),
                              SizedBox(width: 3,),
                              Column(
                                children: [
                                  Icon(Icons.people,size: 20,color: Colors.black45,),
                                  Text("4",style: TextStyle(fontSize: 12),)
                                ],
                              ),
                              SizedBox(width: 3,),
                              Column(
                                children: [
                                  Icon(Icons.location_city,size: 20,color: Colors.black45,),
                                  Text("6",style: TextStyle(fontSize: 12),)
                                ],
                              ),

                            ],
                          ),
                          SizedBox(width: 5,),
                          Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(

                                  // borderRadius: BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(color: Colors.black12,width: 1,style: BorderStyle.solid),
                                    borderRadius: BorderRadius.circular(4)

                                ),
                                width: 95,
                                padding: EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                                margin: EdgeInsets.symmetric(vertical: 2),
                                child: Row(
                                  children: [
                                    Text("edit".tr(),style: TextStyle(fontSize: 12),),
                                    Spacer(),
                                    Icon(Icons.edit,size: 15,)
                                  ],
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(

                                  // borderRadius: BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(color: Colors.black12,width: 1,style: BorderStyle.solid),
                                    borderRadius: BorderRadius.circular(4)

                                ),
                                width: 95,
                                padding: EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                                margin: EdgeInsets.symmetric(vertical: 2),
                                child: Row(
                                  children: [
                                    Text("hide".tr(),style: TextStyle(fontSize: 12),),
                                    Spacer(),
                                    Icon(Icons.hide_image,size: 15,)
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: (){
                                  showDownloadSheet();
                                },
                                child: Container(
                                  decoration: BoxDecoration(

                                    // borderRadius: BorderRadius.all(Radius.circular(6)),
                                      border: Border.all(color: Colors.black12,width: 1,style: BorderStyle.solid),
                                      borderRadius: BorderRadius.circular(4)

                                  ),
                                  width: 95,
                                  padding: EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                                  margin: EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    children: [
                                      Text("copyToAll".tr(),style: TextStyle(fontSize: 12),),
                                      Spacer(),
                                      Icon(Icons.copy_all,size: 15,)
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(

                                  // borderRadius: BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(color: Colors.black12,width: 1,style: BorderStyle.solid),
                                    borderRadius: BorderRadius.circular(4)

                                ),
                                width: 95,
                                padding: EdgeInsets.symmetric(vertical: 6,horizontal: 6),
                                margin: EdgeInsets.symmetric(vertical: 2),
                                child: Row(
                                  children: [
                                    Text("delete".tr(),style: TextStyle(fontSize: 12),),
                                    Spacer(),
                                    Icon(Icons.delete,size: 15,)
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),

                    ],
                  ),
                );
              })

            ],
          ),),
        ),
        SizedBox(
          height: 30,
        ),
        Row(
          children: [
            TextButton(
              onPressed: () async {
               ServiceExtraModel? mod = await Navigator.of(widget.context).push(CupertinoPageRoute(builder: (context)=>NewExtraScreen()));

               if(mod!=null){
                 widget.updateServiceExtrasList(widget.serviceExtras..add(mod));
               }

              },
              style: TextButton.styleFrom(
                  elevation: 5,backgroundColor: primaryColor
              ),
              child: Text('newExtra'.tr(), style: TextStyle(fontSize: 16,color: Colors.white)),
            ),
            Spacer(),
          ],
        ),
      ],
    );
  }


  void showDownloadSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'copyToAllServices'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'copyToSameCategory'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),

          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'close'.tr(),
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

}
