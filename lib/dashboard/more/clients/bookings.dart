import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/main_menu_appointments.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/new_appointment.dart';
import 'package:bookinzy/dashboard/more/payments/more_payments.dart';
import 'package:bookinzy/dashboard/more/reports/reports_screen.dart';
import 'package:bookinzy/dashboard/more/view_coupons.dart';
import 'package:bookinzy/dashboard/more/view_giftcards.dart';
import 'package:bookinzy/dashboard/more/view_taxes.dart';
import 'package:bookinzy/dashboard/more/view_workflows.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class BookingsMore extends StatefulWidget {
  const BookingsMore({super.key});

  @override
  _BookingsMoreState createState() => _BookingsMoreState();
}

class _BookingsMoreState extends State<BookingsMore> {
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
                          //    Navigator.of(context).pop();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            child: Icon(
                              Icons.arrow_back,
                              color: black,
                              size: 0,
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
                            'bookings'.tr(),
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
                      children: [  GestureDetector(
                        onTap: () {

                          Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewAppointmentScreen()));
                        },
                        child: moreListTile(
                            title: "addNewBooking".tr(),
                            subtitle: "addNewBookingDesc".tr(),
                            icon: Icons.add),
                      ),

                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => MainMenuAppointments()));
                          },
                          child: moreListTile(
                              title: "bookingList".tr(),
                              subtitle: "bookingListDesc".tr(),
                              icon: Icons.search),
                        ),

                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => MorePayments()));
                          },
                          child: moreListTile(
                              title: "payments".tr(),
                              subtitle: "paymentsDesc".tr(),
                              icon: Icons.reviews_outlined),
                        ),

                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ReportsScreen()));

                           /* Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => AutomatedMessages()));*/
                          },
                          child: moreListTile(
                              title: "bookingSummary".tr(),
                              subtitle: "bookingSummaryDesc".tr(),
                              icon: Icons.message_outlined),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ViewCoupons()));
                          },
                          child: moreListTile(
                              title: "coupons".tr(),
                              subtitle: "couponsDesc".tr(),
                              icon: Icons.receipt_long),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ViewGiftCards()));
                          },
                          child: moreListTile(
                              title: "giftCards".tr(),
                              subtitle: "giftCardsDesc".tr(),
                              icon: Icons.receipt_outlined),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ViewTaxes()));
                          },
                          child: moreListTile(
                              title: "taxes".tr(),
                              subtitle: "taxesDesc".tr(),
                              icon: Icons.recent_actors),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ViewWorkflow()));
                          },
                          child: moreListTile(
                              title: "workflows".tr(),
                              subtitle: "workflowsDesc".tr(),
                              icon: Icons.recent_actors),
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
      {required String title,
      required String subtitle,
      required IconData icon}) {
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
            child: Icon(icon),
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
