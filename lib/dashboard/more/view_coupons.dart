import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/more/add_coupons.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ViewCoupons extends StatefulWidget {
  const ViewCoupons({super.key});

  @override
  State<ViewCoupons> createState() => _ViewCouponsState();
}

class _ViewCouponsState extends State<ViewCoupons> {
  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final ScrollController _horizontalScroll = ScrollController(keepScrollOffset: true);

  String? selectedTime2;

  bool checkboxValue = false;

  int _currentIndex = 0;
  List<String> times = generateTimeSlots();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => AddCouponsScreen()));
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
      ),
      backgroundColor: getBackgroundColor(context),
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
                      'View Coupons',
                      style: appFont(context,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'View and filter coupons',
                        style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 0;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 0
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 0
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "All",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 0
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "1823",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 0
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 2;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 2
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 2
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "Today",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 2
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "34",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 2
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 3;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 3
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 3
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "Tomorrow",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 3
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "34",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 3
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 4;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 4
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 4
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "Yesterday",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 4
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "34",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 4
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 5;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 5
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 5
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "This Month",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 5
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "654",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 5
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  _currentIndex = 6;
                                });
                              },
                              child: Container(
                                width: MediaQuery.of(context).size.width / 5,
                                decoration: BoxDecoration(
                                    color: _currentIndex == 6
                                        ? primaryColor
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.only(),
                                    border: Border.all(
                                        color: _currentIndex == 6
                                            ? primaryColor
                                            : getDividerColor(context),
                                        width: 1,
                                        strokeAlign:
                                            BorderSide.strokeAlignInside)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 2, vertical: 8),
                                child: Center(
                                  child: Column(
                                    children: [
                                      Text(
                                        "This Year",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 6
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      Divider(),
                                      Text(
                                        "6543",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: _currentIndex == 6
                                                ? getCardColor(context)
                                                : primaryColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: searchController,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'Search by reference or service',
                                hintStyle: appFont(context,
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
                                prefixIcon: Icon(Icons.search, color: getIconColor(context),
                                ),
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 12),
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
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        GestureDetector(
                          onTap: () {
                            //showSortSheet();
                            /*  showModalBottomSheet(
                              context: context,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
                              ),
                              builder: (BuildContext context) {
                                return MyFilterBottomSheet();
                              },
                            );*/
                          },
                          child: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: darkGrey,
                                  width: 0.6,
                                  strokeAlign: BorderSide.strokeAlignInside,
                                  style: BorderStyle.solid),
                              borderRadius: BorderRadius.circular(6),
                              color: getCardColor(context),
                            ),
                            child: Center(
                              child: Icon(Icons.filter_list_rounded),
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Wrap(spacing: 8, runSpacing: 5, children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Service 1  X"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Status 1  X"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Staff 1  X"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Customer 1  X"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(20)),
                        child: Text("Date 1  X"),
                      ),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 1),
                        decoration: BoxDecoration(
                            border: Border.fromBorderSide(
                                BorderSide(width: 0.5, color: Colors.black54)),
                            borderRadius: BorderRadius.circular(2),
                            color: Colors.grey),
                        child: Text("Reset All",
                            style: (TextStyle(color: getCardColor(context)))),
                      ),
                    ]),
                    SizedBox(
                      height: 10,
                    ),
                    Divider(
                      height: 1,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          color: getCardColor(context),
                          child: Column(children: [
                            Container(
                              width: 80,
                              height: 24,
                              padding:
                                  EdgeInsets.only(top: 2, bottom: 2, left: 10),
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "CODE",
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            SizedBox(
                                width: 80,
                                child: Divider(
                                  height: 1,
                                )),
                            ...[1, 2, 3, 4, 5]
                                .map((e) => Column(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            //  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ViewAppointment()));
                                          },
                                          child: Container(
                                            width: 80,
                                            height: 50,
                                            padding: EdgeInsets.only(
                                                top: 2, bottom: 2, left: 10),
                                            alignment: Alignment.centerLeft,
                                            child: Text(
                                              "ALSHIFA",
                                              style: appFont(context,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: primaryColor),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                            width: 80,
                                            child: Divider(
                                              height: 1,
                                            )),
                                      ],
                                    ))
                                
                          ]),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            controller: _horizontalScroll,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Discount",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Usage Limit",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Times Used",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Status",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Usage History",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    Container(
                                      width: 100,
                                      height: 24,
                                      padding: EdgeInsets.only(
                                          top: 2, bottom: 2, left: 10),
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Created At",
                                        style: appFont(context,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: getTextColor(context)),
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                    SizedBox(
                                      width: 50,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                    width: 750,
                                    child: Divider(
                                      height: 1,
                                    )),
                                ...[1, 2, 3, 4, 5]
                                    .map((e) => Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                //  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>ViewAppointment()));
                                              },
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 100,
                                                    height: 50,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "20.00%",
                                                      style:
                                                          appFont(context,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  getTextColor(context)),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 100,
                                                    height: 24,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "Lifetime",
                                                      style:
                                                          appFont(context,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  getTextColor(context)),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 100,
                                                    height: 24,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "112",
                                                      style:
                                                          appFont(context,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  getTextColor(context)),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 100,
                                                    height: 24,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "Active",
                                                      style:
                                                          appFont(context,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  getTextColor(context)),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 100,
                                                    height: 24,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Icon(Icons
                                                        .downloading_sharp),
                                                  ),
                                                  Container(
                                                    width: 100,
                                                    height: 24,
                                                    padding: EdgeInsets.only(
                                                        top: 2,
                                                        bottom: 2,
                                                        left: 10),
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      "2023-11-24 10:10 AM",
                                                      style:
                                                          appFont(context,
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              color:
                                                                  getTextColor(context)),
                                                      textAlign:
                                                          TextAlign.start,
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      //  showOptionsPopupMenu(context);
                                                    },
                                                    child: SizedBox(
                                                      width: 50,
                                                      child: Image.asset(
                                                        "assets/images/ellipsis.png",
                                                        height: 20,
                                                        width: 20,
                                                        color: black,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                                width: 750,
                                                child: Divider(
                                                  height: 1,
                                                )),
                                          ],
                                        ))
                                    ,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      height: 0.5,
                      thickness: 0.5,
                      color: Colors.black54,
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      children: [
                        Text(
                          "Showing 2 of 2",
                          style: TextStyle(
                            color: Colors.blueGrey.shade700,
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        // Text("View More",style: TextStyle(color: Colors.blueGrey.shade700,fontSize: 14,fontWeight: FontWeight.w400,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(),
        ],
      ),
    );
  }
}
