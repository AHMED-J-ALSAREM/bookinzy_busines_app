import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:bookinzy/dashboard/clients/client_reviews.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ClientStatistics extends StatefulWidget {
  const ClientStatistics({super.key});

  @override
  _ClientStatisticsState createState() => _ClientStatisticsState();
}

class _ClientStatisticsState extends State<ClientStatistics> {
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
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => AddClientScreen()));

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
          },
          child: Row(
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
      ),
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
                            //    Navigator.of(context).pop();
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
                        SizedBox(
                          width: 20,
                        ),
                        Column(
                          children: [

                            CircularAvatar(radius:30),
                          ],
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Espinue Platform',
                                style: appFont(context,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                'espinue@gmail.com',
                                style: appFont(context,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                              Text(
                                '+932676472657',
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
                    height: 15,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                            Text("Bookings",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("SAR ",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),

                                Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Text("Payments",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                            Text("Upcoming",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),

                                Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Text("Finished",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                            Text("Approved",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),

                                Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Text("Rejected",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 15,
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                            Text("Cancelled",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                      Container(
                        width: w/2.5,
                        height: w/3.2,
                        padding: EdgeInsets.symmetric(vertical: 20),
                        decoration: BoxDecoration(color: getCardColor(context),borderRadius: BorderRadius.circular(20),border: Border.all(color: Colors.grey)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("",style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500)),

                                Text("0",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Text("Reviews",style: TextStyle(fontSize: 20,color: Colors.grey),),
                          ],
                        ),
                      ),
                    ],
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
                'View Reviews',
                style: TextStyle(
                    color: getTextColor(context),
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ClientReviews()));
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

}
