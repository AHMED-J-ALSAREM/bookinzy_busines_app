import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/notifications/notifications_setting.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainMenuNotifications extends StatefulWidget {
  const MainMenuNotifications({super.key});

  @override
  _MainMenuNotificationsState createState() => _MainMenuNotificationsState();
}

class _MainMenuNotificationsState extends State<MainMenuNotifications> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();


  final ScrollController
  _horizontalScroll=ScrollController(keepScrollOffset: true);


  int _currentIndex = 0;

  final GlobalKey<ScrollableState> _key = GlobalKey();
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
      /*floatingActionButton:
      SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewAppointmentScreen()));

          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(),style: TextStyle(fontSize: 18,color: getCardColor(context))),
              SizedBox(width: 5,),
              Icon(Icons.add,size: 30,color: getCardColor(context))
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
                SizedBox(
                  height: 40,
                ),
                Stack(
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: (){


                          //  Navigator.of(context).pop();

                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(

                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.00, 0.00),
                      child: GestureDetector(
                        onTap: (){
                        },
                        child: Padding(
                          padding: EdgeInsets.all(10),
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
                      alignment: AlignmentDirectional(1.00, 0.00),
                      child: GestureDetector(
                        onTap: (){
                          Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NotificationsSettings()));

                        },
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Container(
                            child: Icon(Icons.settings,size: 22),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Divider(),
                SizedBox(height: 10,),
                Expanded(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 1;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 1
                                            ? getTextColor(context)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                        border: Border.all(
                                            color: _currentIndex == 1
                                                ? getTextColor(context)
                                                : getDividerColor(context),
                                            width: 1,
                                            strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "Appointments",
                                      textAlign: TextAlign.center,
                                      style: appFont(context,
                                          color: _currentIndex == 1
                                              ? getCardColor(context)
                                              : getTextColor(context),
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2,),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 2;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 2
                                            ? getTextColor(context)
                                            : Colors.transparent,borderRadius: BorderRadius.all(
                                      Radius.circular(20),
                                    ),
                                        border: Border.all(
                                            color: _currentIndex == 2
                                                ? getTextColor(context)
                                                : getDividerColor(context),
                                            width: 1,
                                            strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "Reviews",
                                      textAlign: TextAlign.center,
                                      style: appFont(context,
                                          color: _currentIndex == 2
                                              ? getCardColor(context)
                                              : getTextColor(context),
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2,),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 3;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 3
                                            ? getTextColor(context)
                                            : Colors.transparent,borderRadius: BorderRadius.all(
                                      Radius.circular(20),
                                    ),
                                        border: Border.all(
                                            color: _currentIndex == 3
                                                ? getTextColor(context)
                                                : getDividerColor(context),
                                            width: 1,
                                            strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "Notification logs",
                                      textAlign: TextAlign.center,
                                      style: appFont(context,
                                          color: _currentIndex == 3
                                              ? getCardColor(context)
                                              : getTextColor(context),
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 2,),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _currentIndex = 4;
                                    });
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: _currentIndex == 4
                                            ? getTextColor(context)
                                            : Colors.transparent,borderRadius: BorderRadius.all(
                                      Radius.circular(20),
                                    ),

                                        border: Border.all(
                                            color: _currentIndex == 4
                                                ? getTextColor(context)
                                                : getDividerColor(context),
                                            width: 1,
                                            strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "News",
                                      textAlign: TextAlign.center,
                                      style: appFont(context,
                                          color: _currentIndex == 4
                                              ? getCardColor(context)
                                              : getTextColor(context),
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 15,),
                        Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                            margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 25),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: getDividerColor(context),
                                    width: 1

                                )
                                ),
                                child: Row(
                                  children: [

                                    SizedBox(
                                      height: 75,
                                      width: 80,
                                      child: Stack(
                                        children: [

                                          CircularAvatar(radius:35),
                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: Container(
                                                  height: 30,
                                                  width: 30,
                                                  decoration: BoxDecoration(
                                                    color: primaryColor,
                                                    shape: BoxShape.circle,

                                                  ),
                                                  child:Center(
                                                    child: Icon(Icons.camera_alt_outlined,color: getCardColor(context),size: 18),
                                                  )
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              'New Appointment (DEMO)',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '2 days ago',
                                              style: appFont(context,
                                                      color: getSecondaryTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '10 am today blow dry for jack booked with wendy',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                ),

                                SizedBox(height: 5,),
                                Container(
                            margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 25),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: getDividerColor(context),
                                    width: 1

                                )
                                ),
                                child: Row(
                                  children: [

                                    SizedBox(
                                      height: 75,
                                      width: 80,
                                      child: Stack(
                                        children: [

                                          CircularAvatar(radius:35),
                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: Container(
                                                  height: 30,
                                                  width: 30,
                                                  decoration: BoxDecoration(
                                                    color: primaryColor,
                                                    shape: BoxShape.circle,

                                                  ),
                                                  child:Center(
                                                    child: Icon(Icons.camera_alt_outlined,color: getCardColor(context),size: 18),
                                                  )
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              'New Appointment (DEMO)',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '2 days ago',
                                              style: appFont(context,
                                                      color: getSecondaryTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '10 am today blow dry for jack booked with wendy',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                ),

                                SizedBox(height: 5,),
                                Container(
                            margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 25),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: getDividerColor(context),
                                    width: 1

                                )
                                ),
                                child: Row(
                                  children: [

                                    SizedBox(
                                      height: 75,
                                      width: 80,
                                      child: Stack(
                                        children: [

                                          CircularAvatar(radius:35),
                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: Container(
                                                  height: 30,
                                                  width: 30,
                                                  decoration: BoxDecoration(
                                                    color: primaryColor,
                                                    shape: BoxShape.circle,

                                                  ),
                                                  child:Center(
                                                    child: Icon(Icons.camera_alt_outlined,color: getCardColor(context),size: 18),
                                                  )
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              'New Appointment (DEMO)',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '2 days ago',
                                              style: appFont(context,
                                                      color: getSecondaryTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '10 am today blow dry for jack booked with wendy',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                ),

                                SizedBox(height: 5,),
                                Container(
                            margin: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
                                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 25),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                    color: getDividerColor(context),
                                    width: 1

                                )
                                ),
                                child: Row(
                                  children: [

                                    SizedBox(
                                      height: 75,
                                      width: 80,
                                      child: Stack(
                                        children: [

                                          CircularAvatar(radius:35),
                                          Align(
                                              alignment: Alignment.bottomRight,
                                              child: Container(
                                                  height: 30,
                                                  width: 30,
                                                  decoration: BoxDecoration(
                                                    color: primaryColor,
                                                    shape: BoxShape.circle,

                                                  ),
                                                  child:Center(
                                                    child: Icon(Icons.camera_alt_outlined,color: getCardColor(context),size: 18),
                                                  )
                                              )
                                          )
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              'New Appointment (DEMO)',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w600,
                                                      fontSize: 14),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '2 days ago',
                                              style: appFont(context,
                                                      color: getSecondaryTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12),
                                            ),
                                          ),
                                          SizedBox(height: 5,),
                                          Padding(
                                            padding: const EdgeInsets.only(left: 15.0),
                                            child: Text(
                                              '10 am today blow dry for jack booked with wendy',
                                              style: appFont(context,
                                                      color: getTextColor(context),
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                ),

                                SizedBox(height: 5,),
                              ],
                            ),
                          )

                        ),
                      ],
                    )),

                SizedBox(height: 10,),

              ],
            ),
          ),
          Container(
              color: getCardColor(context),
              child: Divider(height: 2, color: getDividerColor(context))),
        ],
      ),
    );
  }

  void showDownloadSheet(){
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text('Export to CSV',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Import CSV',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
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
            child: Text('Close',style: appFont(context, color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }
  void showSortSheet(){
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: SizedBox(
                  height: 70,
                  child: Center(child: Text('SORT BY',style: appFont(context, color: primaryColor,fontSize: 18,fontWeight: FontWeight.w700),))),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('ID',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Customer Name',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Phone',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Last Appointment',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Gender',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Date of Birth',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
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
            child: Text('Close',style: appFont(context, color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }

  void showOptionsPopupMenu(BuildContext context) {
    // final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[

            CupertinoActionSheetAction(
              child: Text('Info',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Delete',style: appFont(context, color: Colors.red,fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Edit',style: appFont(context, color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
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
            child: Text('Close',style: appFont(context, color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }



}
