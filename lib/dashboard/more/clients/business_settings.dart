import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/more/business_settings/locations.dart';
import 'package:bookinzy/dashboard/more/clients/account_settings.dart';
import 'package:bookinzy/dashboard/more/clients/bookings.dart';
import 'package:bookinzy/dashboard/more/clients/clients.dart';
import 'package:bookinzy/dashboard/more/clients/payments_settings.dart';
import 'package:bookinzy/dashboard/more/clients/share_booking_form.dart';
import 'package:bookinzy/dashboard/more/clients/team_settings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class BusinessSettings extends StatefulWidget {
  const BusinessSettings({super.key});

  @override
  _BusinessSettingsState createState() => _BusinessSettingsState();
}

class _BusinessSettingsState extends State<BusinessSettings> {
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
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      //   floatingActionButton:
      /*SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>AddClientScreen()));

            */
      /* showCupertinoModalPopup(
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
            );*/
      /*

          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(),style: TextStyle(fontSize: 18)),
              SizedBox(width: 5,),
              Icon(Icons.add,size: 30,)
            ],
          ),
        ),
      ),*/
      body: Column(
        children: [
          Expanded(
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
                            'Business Settings',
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
                          showDownloadSheet();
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
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [

                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => AccountSettings()));
                          },
                          child: moreListTile(
                            title: "Account Settings",
                            subtitle: "........",
                          ),
                        ),

                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>SharePageScreen()));
                            /*Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => BookingFormSettings()));*/
                          },
                          child:
                          moreListTile(
                            title: "Booking Form",
                            subtitle: "........",
                          ),
                        ),
                        const Divider(),
                        moreListTile(
                          title: "Service",
                          subtitle: "........",
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ClientsMore()));
                          },
                          child: moreListTile(
                            title: "Clients",
                            subtitle: "........",
                          ),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => BookingsMore()));
                          },
                          child: moreListTile(
                            title: "Bookings",
                            subtitle: "........",
                          ),
                        ),

                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => TeamSettings()));
                          },
                          child:
                          moreListTile(
                          title: "Staff",
                          subtitle: "........",
                        ),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => LocationSettings()));
                          },
                          child: moreListTile(
                            title: "Locations",
                            subtitle: "........",
                          ),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => PaymentSettings()));
                          },
                          child: moreListTile(
                            title: "Payments",
                            subtitle: "........",
                          ),
                        ),

                        const Divider(),
                        moreListTile(
                          title: "Custom Forms",
                          subtitle: "........",
                        ),
                        const Divider(),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
              ],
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

  void showDownloadSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'View',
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
                'Edit Review',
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
                'Delete',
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

  Row moreListTile(
      {required String title, required String subtitle, IconData? icon}) {
    return Row(
      children: [
        Container(
          height: 50,
          width: 50,
          margin: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          padding: EdgeInsets.all(5),
          decoration:
              BoxDecoration(color: getCardColor(context), shape: BoxShape.circle),
          child: Center(
            child: icon == null ? SizedBox() : Icon(icon),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: appFont(context,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: getTextColor(context)),
              ),
              Text(
                subtitle,
                style: appFont(context,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
