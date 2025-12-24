import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class NotificationsSettings extends StatefulWidget {
  const NotificationsSettings({super.key});

  @override
  _NotificationsSettingsState createState() => _NotificationsSettingsState();
}

class _NotificationsSettingsState extends State<NotificationsSettings> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final int _currentIndex = 1;

  final bool _open = false;
  final bool _open2 = false;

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
      /* floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            showNewSheet();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18)),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.add,
                size: 30,
              )
            ],
          ),
        ),
      ),*/
      body: Column(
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
                alignment: AlignmentDirectional(0.00, 0.00),
                child: GestureDetector(
                  onTap: () {},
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
              /*  Align(
                alignment: AlignmentDirectional(1.00, 0.00),
                child: GestureDetector(
                  onTap: () {
                   // showDownloadSheet();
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
              ),*/
            ],
          ),
          Divider(),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'My Notification Settings',
                        style: appFont(context,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Row(
                        children: [
                          /* Text(
                            '1 - 7 April, 2023',
                            style: appFont(context,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: getTextColor(context)),
                          ),
                          Icon(Icons.keyboard_arrow_down_outlined)*/
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Stay up-to-date with notifications',
                        style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose which type of notificaitons you want to receive. YOu can control mobile application notifications under',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'device notification settings',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: primaryColor),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),


                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Activity and Locations',
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),   Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose which events you want to be notified about.',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Notify me about',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),),
                      SizedBox(
                        height: 10,
                      ),
                    Container(
                      height: 50,
                      padding:
                      EdgeInsets.only(left: 10, bottom: 5),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(
                              Radius.circular(6)),
                          border: Border.all(
                            color: primaryColor,
                            width: 0.6,
                          ),
                          color: getCardColor(context)),
                      child: DropdownButton<String>(
                        items: ["Activity concerning all team members"]
                            .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                            .toList(),
                        isExpanded: true,
                        hint: Text("choose".tr()),
                        value: "Activity concerning all team members",
                        underline: SizedBox.shrink(),
                        padding: EdgeInsets.only(top: 5),
                        style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {
                          // setState(() {
                          //   _selectedCapacity = value!;
                          // });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'For Locations',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),),
                      SizedBox(
                        height: 10,
                      ),


              SizedBox(
                height: 50,
                child: TextFormField(
                  controller: TextEditingController(text:"Eapinue"),
                  obscureText: false,

                  decoration: InputDecoration(

                    hintText: 'Enter your email here...',
                    enabled: false,

                    suffix: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Text(
                        'Change',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: primaryColor),
                      ),
                    ),
                    labelStyle: appFont(context,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: Colors.black),
                    hintStyle: appFont(context,
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                        color: Colors.black
                    ),

                    contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    disabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: darkGrey,
                        width: 0.6,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: darkGrey,
                        width: 0.6,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: primaryColor,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.red,
                        width: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.red,
                        width: 0.3,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    filled: true,
                    fillColor: getCardColor(context),
                  ),
                  style: appFont(context,
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    color: Colors.black
                  ),
                ),
              ),
                    SizedBox(
                      height: 30,
                    ),


                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Appointments',
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),   Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose the types of appointment activity to get notified about.',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    AppointmentNotifcationWidget(title: 'New Appointments & marketplace sales',subtitle: "When new appointments are booked and vouchers or memberships bought",),
                    AppointmentNotifcationWidget(title: 'Confirmations',subtitle: 'When appointments are marked as confirmed',),
                    AppointmentNotifcationWidget(title: 'Reschdules',subtitle: 'When appointment times are updated',),
                    AppointmentNotifcationWidget(title: 'No-Shows',subtitle: 'When appointments are marked as no-show',),
                    AppointmentNotifcationWidget(title: 'Arrivals',subtitle: 'When appointments are marked as arrived',),
                    AppointmentNotifcationWidget(title: 'Started',subtitle: 'When appointments are marked as started',),
                    AppointmentNotifcationWidget(title: 'Cancellations',subtitle: 'When appointments become cancelled',),
                    SizedBox(
                      height: 30,
                    ),


                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Online sales',
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),   Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose the types of online sales activity to get notified about.',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),
                    AppointmentNotifcationWidget(title: 'Product orders',subtitle: "When clients purchase your products online",),
                    SizedBox(
                      height: 30,
                    ),


                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Online tips',
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),   Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose the types of online tips activity to get notified about.',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),
                    AppointmentNotifcationWidget(title: 'Tips',subtitle: "When clients leave a tip online.",),
                    SizedBox(
                      height: 30,
                    ),


                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Ratings and reviews',
                        style: appFont(context,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),   Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Choose how you want to be notified about new reviews.',
                        style: appFont(context,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: getTextColor(context)),
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),
                    AppointmentNotifcationWidget(title: 'Reviews',subtitle: "When clients leave a review online",),

                    AppointmentNotifcationWidget(title: 'Activity summary email',subtitle: "Opt into a summary report of reviews",),

                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
                      child: TextButton(
                        onPressed: () async {
                          Navigator.of(context).pop();


                        },
                        style: TextButton.styleFrom(

                          elevation: 5,

                        ),
                        child: Text('Save',style: TextStyle(fontSize: 18)),
                      ),
                    ),

                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
        ],
      ),
    );


  }

  Widget reportsItemWidget(String text){
    return GestureDetector(
      onTap: (){
      },
      child: Container(
        margin: EdgeInsets.only(
            left: 0.0, right: 20.0, top: 5.0,bottom: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[

            Text(
              text,
              style: appFont(context,
                      color: getTextColor(context),
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              color: getTextColor(context),
              size: 18,
            )
          ],
        ),
      ),
    );
  }




  void showEditSheet(String image, String name) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              onPressed: () {},
              child: Column(
                children: [
                  SizedBox(
                    height: 15,
                  ),

                  CircularAvatar(radius: 35,url: image,),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    name,
                    style: appFont(context,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: getTextColor(context)),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'Monday, 3 April',
                    style: appFont(context,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: getTextColor(context)),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                ],
              ),
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Edit this day',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.mode_edit_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Set regular shifts',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.access_time_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Add time off',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Delete this day',
                      style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(
                      Icons.delete_outline_outlined,
                      color: Colors.redAccent,
                    ),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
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

  void showNewSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Time off',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Business closed periods',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.calendar_today_outlined),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      'Team Member',
                      style: TextStyle(
                          color: getTextColor(context),
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                    ),
                    Spacer(),
                    Icon(Icons.person),
                  ],
                ),
              ),
              onPressed: () {
                // Handle option 1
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


class AppointmentNotifcationWidget extends StatefulWidget {
  String title;
  String subtitle;
  AppointmentNotifcationWidget({super.key, required this.title,required this.subtitle});

  @override
  State<AppointmentNotifcationWidget> createState() => _AppointmentNotifcationWidgetState();
}

class _AppointmentNotifcationWidgetState extends State<AppointmentNotifcationWidget> {

  bool check = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Theme(
            data: ThemeData(
              checkboxTheme: CheckboxThemeData(
                visualDensity: VisualDensity.compact,
                materialTapTargetSize:
                MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              unselectedWidgetColor: Colors.grey,
            ),
            child: Checkbox(
              value: check,
              onChanged: (newValue) async {
                setState(() => check = newValue!);
              },
              activeColor: primaryColor,
              checkColor: getCardColor(context),
            ),
          ),
          SizedBox(width: 5,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Text(
                widget.title,
                style: appFont(context,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: getTextColor(context)),
              ),Text(
                widget.subtitle,
                style: appFont(context,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey),
              ),],
            ),
          )
        ],
      ),
    );
  }
}

