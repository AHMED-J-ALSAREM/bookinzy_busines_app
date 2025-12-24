import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/clients/client_statistics.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ClientDetail extends StatefulWidget {
  CustomerModel customerModel;
  ClientDetail({super.key, required this.customerModel});

  @override
  _ClientDetailState createState() => _ClientDetailState();
}

class _ClientDetailState extends State<ClientDetail> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final int _currentIndex = 0;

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

    CustomerModel customer = widget.customerModel;

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
    /*  floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) =>  AddClientScreen()));

            *//* showCupertinoModalPopup(
              context: context,
              builder: (context) {
                return CupertinoActionSheet(
                  actions: <Widget>[
                    CupertinoActionSheetAction(
                      child: Text('Add new Service',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: ()  {
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewSingleServiceScreen()));


                      },
                    ),
                    CupertinoActionSheetAction(
                      child: Text('Add new Category',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: () {
                        // Handle option 2
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewCategoryScreen()));

                      },
                    ),
                  ],
                  cancelButton: CupertinoActionSheetAction(
                    child: Text('Close',style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
                    isDefaultAction: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            );*//*
          },
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18,color: getCardColor(context))),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.add,
                size: 30,color: getCardColor(context)
              )
            ],
          ),
        ),
      ),*/
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(
                    height: 40,
                  ),
                  Stack(
                    children: [
                      Align(
                        alignment: const AlignmentDirectional(-1.00, 0.00),
                        child: GestureDetector(
                          onTap: () {
                                Navigator.of(context).pop();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              child: Icon(
                                Icons.arrow_back,
                                color: black,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: const AlignmentDirectional(-1.00, 0.00),
                        child: GestureDetector(
                          onTap: () {},
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 50),
                            child: Text(
                              '',
                              style: appFont(context,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: getTextColor(context)),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: const AlignmentDirectional(1.00, 0.00),
                        child: GestureDetector(
                          onTap: () {
                            showMore();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10.0),
                            child: Container(
                              child: Image.asset(
                                "assets/images/ellipsis.png",
                                height: 22,
                                width: 22,
                                color: black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 10),
                    child: Row(
                      children: [
                        const SizedBox(
                          width: 20,
                        ),

                        CircularAvatar(radius: 30,url: customer.profileImage,),
                        const SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                "${customer.firstName??""} ${customer.lastName??""}",
                                style: appFont(context,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                customer.email??"",
                                style: appFont(context,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                customer.phoneNumber??"",
                                style: appFont(context,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 0,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 0.0),
                    child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex:2,
                            child:  Container(
                              margin: const EdgeInsets.only(
                                  left: 20,right: 35),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4.0, horizontal: 5),
                              color: Colors.green.shade100,
                              child: Center(
                                child: Text(
                                  "New Client",
                                  style:
                                  TextStyle(color: Colors.black, fontSize: 14),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(children: [
                              Text(
                                "0",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                "Bookings",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    color: Colors.black87,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400),
                              ),
                            ]),
                          ),
                          Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Text(
                                        "SAR ",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.black87,
                                            fontSize: 10,
                                            fontWeight: FontWeight.w400),
                                      ),
                                      Text(
                                        "0",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.w700),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    "Payments",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ]),
                          ),
                          Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "0",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.green,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    "Reviews",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.black87,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400),
                                  ),
                                ]),
                          ),
                        ]),
                  ),
                  Divider(),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: TextButton(
                              onPressed: () async {},
                              style: TextButton.styleFrom(
                                  elevation: 5, backgroundColor: getDividerColor(context)),
                              child: Image.asset(
                                "assets/images/ellipsis.png",
                                height: 22,
                                width: 22,
                                color: black,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: TextButton(
                              onPressed: () async {},
                              style: TextButton.styleFrom(
                                  elevation: 5, backgroundColor: primaryColor),
                              child: Text('New Booking',
                                  style: TextStyle(fontSize: 18)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Wrap(spacing: 4, runSpacing: 4, children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("All"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Appointments"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Payments"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Reviews"),
                      ),
                    ]),
                  ),
                  const SizedBox(
                    height: 10,
                  ),Text(
                    "    Past",
                    style:
                    TextStyle(color: Colors.black, fontSize: 16,fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    padding: EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: getCardColor(context),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 10,),
                        Expanded(
                            child: Row(
                          children: [
                            Image.asset(
                              "assets/images/icons/status/approved.png",
                              height: 17,
                              width: 17,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("Appointment"),
                          ],
                        )),
                        Icon(Icons.access_time_sharp,size: 17,),
                        Text("10:00am",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Icon(Icons.calendar_today_outlined,size: 17,),
                        Text("20/0/2023",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Image.asset(
                          "assets/images/ellipsis.png",
                          height: 14,
                          width: 14,
                          color: black,
                        ),
                        SizedBox(width: 10,),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                        color: getCardColor(context),
                        border: Border.all(color: Colors.black26)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text(
                                "Body Care",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Spacer(),

                              SizedBox(
                                  width: 120, child: Text("{Currency} 25")),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("10:00am - 11:00pm (1h 30min)"),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("{Staff_Name}"),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4.0, horizontal: 20),
                              color: getSecondaryTextColor(context),
                              child: Text(
                                "1X",
                                style:
                                    TextStyle(color: getCardColor(context), fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    padding: EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: getCardColor(context),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 10,),
                        Expanded(
                            child: Row(
                          children: [
                            Image.asset(
                              "assets/images/icons/status/approved.png",
                              height: 17,
                              width: 17,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("Appointment"),
                          ],
                        )),
                        Icon(Icons.access_time_sharp,size: 17,),
                        Text("10:00am",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Icon(Icons.calendar_today_outlined,size: 17,),
                        Text("20/0/2023",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Image.asset(
                          "assets/images/ellipsis.png",
                          height: 14,
                          width: 14,
                          color: black,
                        ),
                        SizedBox(width: 10,),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                        color: getCardColor(context),
                        border: Border.all(color: Colors.black26)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text(
                                "Body Care",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Spacer(),

                              SizedBox(
                                  width: 120, child: Text("{Currency} 25")),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("10:00am - 11:00pm (1h 30min)"),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("{Staff_Name}"),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4.0, horizontal: 20),
                              color: getSecondaryTextColor(context),
                              child: Text(
                                "1X",
                                style:
                                    TextStyle(color: getCardColor(context), fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    padding: EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: getCardColor(context),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 10,),
                        Expanded(
                            child: Row(
                          children: [
                            Image.asset(
                              "assets/images/icons/status/approved.png",
                              height: 17,
                              width: 17,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text("Appointment"),
                          ],
                        )),
                        Icon(Icons.access_time_sharp,size: 17,),
                        Text("10:00am",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Icon(Icons.calendar_today_outlined,size: 17,),
                        Text("20/0/2023",style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(width: 15,),
                        Image.asset(
                          "assets/images/ellipsis.png",
                          height: 14,
                          width: 14,
                          color: black,
                        ),
                        SizedBox(width: 10,),
                      ],
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                        color: getCardColor(context),
                        border: Border.all(color: Colors.black26)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Text(
                                "Body Care",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              Spacer(),

                              SizedBox(
                                  width: 120, child: Text("{Currency} 25")),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text("10:00am - 11:00pm (1h 30min)"),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text("{Staff_Name}"),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4.0, horizontal: 20),
                              color: getSecondaryTextColor(context),
                              child: Text(
                                "1X",
                                style:
                                    TextStyle(color: getCardColor(context), fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ),
          ),
          Container(
              color: getCardColor(context),
              child: Divider(
                height: 2,
              )),
        ],
      ),
    );
  }

  void showMore() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'Client Statistics',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ClientStatistics()));
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Edit Client',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Add Note',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Delete Client',
                style: TextStyle(
                    color: getTextColor(context),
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
              'Close',
              style: TextStyle(
                  color: getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }

  void showSortSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: SizedBox(
                  height: 70,
                  child: Center(
                      child: Text(
                    'SORT BY',
                    style: TextStyle(
                        color: primaryColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w700),
                  ))),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'ID',
                style: TextStyle(
                    color: getTextColor(context),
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
                'Customer Name',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Phone',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Last Appointment',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Gender',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Date of Birth',
                style: TextStyle(
                    color: getTextColor(context),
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
              'Close',
              style: TextStyle(
                  color: getTextColor(context),
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}
