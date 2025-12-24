import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/setupguide/new_service/new_single_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChooseServiceTypeScreen extends StatefulWidget {
  const ChooseServiceTypeScreen({super.key});

  @override
  _ChooseServiceTypeScreenState createState() => _ChooseServiceTypeScreenState();
}

class _ChooseServiceTypeScreenState extends State<ChooseServiceTypeScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController businessNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();



  List<ServiceTypeItemModel> _serviceList = [
    ServiceTypeItemModel(icon:Icons.folder_open, title: 'Single Service', subtitle: 'Services which can be booked individually', selected: false),
    ServiceTypeItemModel(icon:Icons.folder_copy_outlined, title: 'Package', subtitle: 'Multiple services booked together in one appointment', selected: false),
    ];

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
                    color: getIconColor(context),
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
          Divider(color: getDividerColor(context)),
          SizedBox(height: 10,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(

                        'Choose a service type',
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),


                    SizedBox(height: 0,),
                    ListView.builder(

                      itemCount: _serviceList.length,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context,index){
                        return GestureDetector(
                            onTap: (){
                              _serviceList = _serviceList.map((e) {
                                e.selected = false;
                                return e;
                              }).toList();
                              _serviceList.elementAt(index).selected=!_serviceList.elementAt(index).selected;



                              setState(() {

                              });

                            },
                            child: ServiceWidget(serviceModel: _serviceList.elementAt(index)));
                      },

                    ),
                    SizedBox(height: 25,),



                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 10,),
          Divider(color: getDividerColor(context)),
          SizedBox(height: 10,),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: TextButton(
              onPressed: () async {
                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewSingleServiceScreen()));

              },
              style: TextButton.styleFrom(

                elevation: 5,

              ),
              child: Text('Done',style: TextStyle(fontSize: 18)),
            ),
          ),

          SizedBox(height: 5,),
        ],
      ),
    );
  }
}




class ServiceWidget extends StatefulWidget {

  ServiceTypeItemModel serviceModel;

  ServiceWidget({super.key, required this.serviceModel});

  @override
  State<ServiceWidget> createState() => _ServiceWidgetState();
}

class _ServiceWidgetState extends State<ServiceWidget> {
  @override
  Widget build(BuildContext context) {

    bool selected = widget.serviceModel.selected;

    return Container(
      margin: EdgeInsets.symmetric(vertical: selected?10:11),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
              color: selected?primaryColor:Colors.grey.shade300,
              width: selected?2:1

          )
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: selected?15:16,vertical: 20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Text(

                    widget.serviceModel.title,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                  Text(

                    widget.serviceModel.subtitle,
                    maxLines: 2,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            SizedBox(width: 10,),

            Icon(widget.serviceModel.icon)
          ],
        ),
      ),
    );
  }
}

class ServiceTypeItemModel {
  IconData icon;
  String title;
  String subtitle;
  bool selected;

  ServiceTypeItemModel({required this.icon,required this.title,required this.subtitle,required this.selected});

}


