import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:bookinzy/dashboard/clients/client_reviews2.dart';
import 'package:bookinzy/dashboard/clients/main_menu_clients.dart';
import 'package:bookinzy/dashboard/more/clients/automated_messages.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ClientsMore extends StatefulWidget {
  const ClientsMore({super.key});

  @override
  _ClientsMoreState createState() => _ClientsMoreState();
}

class _ClientsMoreState extends State<ClientsMore> {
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
                            'clients'.tr(),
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
                                builder: (context) => AddClientScreen()));
                          },
                          child: moreListTile(
                              title: "addNewClient".tr(),
                              subtitle: "addNewClientSubtitle".tr(),
                              icon: Icons.add),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => MainMenuClients()));
                          },
                          child: moreListTile(
                              title: "clientsList".tr(),
                              subtitle: "clientsListSubtitle".tr(),
                              icon: Icons.search),
                        ),
                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => ClientReviewsRatings()));
                          },
                          child:  moreListTile(
                              title: "clientReviews".tr(),
                              subtitle: "clientReviewsSubtitle".tr(),
                              icon: Icons.reviews_outlined),
                        ),


                        const Divider(),
                        GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => AutomatedMessages()));
                          },
                          child: moreListTile(
                              title: "automatedMessages".tr(),
                              subtitle: "automatedMessagesSubtitle".tr(),
                              icon: Icons.message_outlined),
                        ),
                        /*
                        const Divider(),
                        moreListTile(
                            title: "clientsForms".tr(),
                            subtitle: "clientsFormsSubtitle".tr(),
                            icon: Icons.receipt_long),
                        const Divider(),
                        moreListTile(
                            title: "clientsNotifications".tr(),
                            subtitle: "clientsNotificationsSubtitle".tr(),
                            icon: Icons.people_outline)
                        */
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
                'view'.tr(),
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
                'editReview'.tr(),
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
                'addNote'.tr(),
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
                'delete'.tr(),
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
              'close'.tr(),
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
                    'sortBy'.tr(),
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
                'id'.tr(),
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
                'customerName'.tr(),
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
                'phone'.tr(),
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
                'lastAppointment'.tr(),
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
                'gender'.tr(),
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
                'dateOfBirth'.tr(),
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
              'close'.tr(),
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
