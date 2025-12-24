import 'package:bookinzy/api/get_payments_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/enums/payment_status_enum.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/payment_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/providers/payment_provider.dart';
import 'package:bookinzy/widgets/payment_info_bottom_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:provider/provider.dart';

class MorePayments extends StatefulWidget {
  const MorePayments({super.key});

  @override
  _MorePaymentsState createState() => _MorePaymentsState();
}

class _MorePaymentsState extends State<MorePayments> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final ScrollController _horizontalScroll = ScrollController(keepScrollOffset: true);
  bool _showFilters = true;
  double _lastOffset = 0;

  final GlobalKey<ScrollableState> _key = GlobalKey();

  String dateSelected = 'All';
  final int _typeIndex = 0;
  PaymentStatus? selectedStatus;
  PaymentMethod? selectedPaymentMethod;

  int? dateFrom;
  int? dateTo;
  int? serviceId;
  int? customerId;
  int? staffId;
  String? paymentStatus;
  String? paymentMethod;
  String? appointmentStatus;
  String? sort;
  String? sortColumn;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    resetFiltersAndLoad();

    _scrollController.addListener(_scrollListener);
    super.initState();
  }

  void resetFiltersAndLoad() {
    Future.microtask(() {
      final paymentProvider =
          Provider.of<PaymentProvider>(context, listen: false);

      paymentProvider.resetFilters(
        from: dateFrom,
        to: dateTo,
        service: serviceId,
        customer: customerId,
        staff: staffId,
        pStatus: paymentStatus,
        aPaymentMethod: selectedPaymentMethod?.name,
        aStatus: appointmentStatus,
        s: sort,
        sColumn: sortColumn,
      );

      paymentProvider.fetchPayments();
    });
  }

  void _scrollListener() {
    if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
      if (_scrollController.offset > _lastOffset && _showFilters) {
        setState(() {
          _showFilters = false;
        });
      }
    } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
      if (_scrollController.offset < _lastOffset && !_showFilters) {
        setState(() {
          _showFilters = true;
        });
      }
    }
    _lastOffset = _scrollController.offset;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final paymentProvider = Provider.of<PaymentProvider>(context, listen: true);



    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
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
                            'paymentsList'.tr(),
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
                const SizedBox(
                  height: 10,
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedContainer(duration: Duration(milliseconds: 0),
                          height: paymentProvider.payments.isEmpty?null:_showFilters ? null : 0,
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 0,
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 0.0),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(children: [
                                        Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          //    mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Text(
                                              "#",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                            Text(
                                              paymentProvider.total.toString(),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700),
                                            ),
                                          ],
                                        ),
                                         Text(
                                          "total".tr(),
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              color: Colors.black87,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w400),
                                        ),
                                      ]),
                                    ),
                                    Expanded(
                                      child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              //    mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Text(
                                                  "SAR ",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.black87,
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400),
                                                ),
                                                Text(
                                                  formatNumberWithPostfix(
                                                      paymentProvider.totalAmount),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.w700),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "payments".tr(),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w400),
                                            ),
                                          ]),
                                    ),
                                    Expanded(
                                      child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              //    mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Text(
                                                  "SAR ",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.black87,
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400),
                                                ),
                                                Text(
                                                  formatNumberWithPostfix(
                                                      paymentProvider.paidAmount),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.green,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.w700),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "paid".tr(),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w400),
                                            ),
                                          ]),
                                    ),
                                    Expanded(
                                      child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                          children: [
                                            Column(
                                              mainAxisAlignment:
                                              MainAxisAlignment.center,
                                              //  mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Text(
                                                  "SAR ",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.black87,
                                                      fontSize: 14,
                                                      fontWeight: FontWeight.w400),
                                                ),
                                                Text(
                                                  formatNumberWithPostfix(
                                                      paymentProvider.dueAmount),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                      color: Colors.red,
                                                      fontSize: 18,
                                                      fontWeight: FontWeight.w700),
                                                ),
                                              ],
                                            ),
                                            Text(
                                              "due".tr(),
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 13,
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
                              padding: const EdgeInsets.symmetric(horizontal: 5),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    getDateItemSelection(
                                        count: paymentProvider.lifetime_count,
                                        title: 'All',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),
                                    getDateItemSelection(
                                        count: paymentProvider.today,
                                        title: 'Today',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),
                                    getDateItemSelection(
                                        count: paymentProvider.tomorrow,
                                        title: 'Tomorrow',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),
                                    getDateItemSelection(
                                        count: paymentProvider.yesterday,
                                        title: 'Yesterday',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),
                                    getDateItemSelection(
                                        count: paymentProvider.this_month,
                                        title: 'This Month',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),
                                    getDateItemSelection(
                                        count: paymentProvider.this_year,
                                        title: 'This Year',
                                        onTapDate: (int? from, int? to,String title) {
                                      setState(() {
                                        dateFrom = from;
                                        dateTo = to;
                                        dateSelected = title;
                                      });
                                      resetFiltersAndLoad();
                                    },selected:dateSelected),


                                  ],
                                ),
                              ),
                            ),
                           /* const SizedBox(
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 0
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 0
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 2
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 2
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 3
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 3
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 4
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 4
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 5
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 5
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                                        width:
                                        MediaQuery.of(context).size.width / 5,
                                        decoration: BoxDecoration(
                                            color: _currentIndex == 6
                                                ? primaryColor
                                                : Colors.transparent,
                                            borderRadius: const BorderRadius.only(),
                                            border: Border.all(
                                                color: _currentIndex == 6
                                                    ? primaryColor
                                                    : getDividerColor(context),
                                                width: 1,
                                                strokeAlign:
                                                BorderSide.strokeAlignInside)),
                                        padding: const EdgeInsets.symmetric(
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
                                              const Divider(),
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
                            ),*/
                            const SizedBox(
                              height: 10,
                            ),

                          ],
                        ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                  children: paymentProvider.paymentMethods
                                      .map((e) => getPaymentMethodItem(
                                      current: e,
                                      selected: selectedPaymentMethod,
                                      onTap: () {
                                        setState(() {
                                          selectedPaymentMethod = e;
                                          if (selectedPaymentMethod?.name ==
                                              "All Types") {
                                            selectedPaymentMethod = null;
                                            paymentMethod = null;
                                          } else {
                                            selectedPaymentMethod = e;
                                            paymentMethod = e.name;
                                          }
                                        });
                                        resetFiltersAndLoad();
                                      }))
                                      .toList())),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            getPaymentStatusItemSelection(
                              isSelected: selectedStatus == null,
                              status: null,
                              flex: 5,
                              onTap: () {
                                setState(() {
                                  selectedStatus = null;
                                  paymentStatus = null;
                                });
                                resetFiltersAndLoad();
                              },
                            ),
                            getPaymentStatusItemSelection(
                              isSelected: selectedStatus == PaymentStatus.paid,
                              status: PaymentStatus.paid,
                              flex: 3,
                              onTap: () {
                                setState(() {
                                  selectedStatus = PaymentStatus.paid;
                                  paymentStatus = PaymentStatus.paid.name;
                                });
                                resetFiltersAndLoad();
                              },
                            ),
                            getPaymentStatusItemSelection(
                              isSelected:
                                  selectedStatus == PaymentStatus.not_paid,
                              status: PaymentStatus.not_paid,
                              flex: 5,
                              onTap: () {
                                setState(() {
                                  selectedStatus = PaymentStatus.not_paid;
                                  paymentStatus = PaymentStatus.not_paid.name;
                                });
                                resetFiltersAndLoad();
                              },
                            ),
                            getPaymentStatusItemSelection(
                              isSelected:
                                  selectedStatus == PaymentStatus.pending,
                              status: PaymentStatus.pending,
                              flex: 5,
                              onTap: () {
                                setState(() {
                                  selectedStatus = PaymentStatus.pending;
                                  paymentStatus = PaymentStatus.pending.name;
                                });
                                resetFiltersAndLoad();
                              },
                            ),
                            getPaymentStatusItemSelection(
                              isSelected:
                                  selectedStatus == PaymentStatus.canceled,
                              status: PaymentStatus.canceled,
                              flex: 5,
                              onTap: () {
                                setState(() {
                                  selectedStatus = PaymentStatus.canceled;
                                  paymentStatus = PaymentStatus.canceled.name;
                                });
                                resetFiltersAndLoad();
                              },
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: Colors.black54,
                        ),

                        const SizedBox(
                          height: 10,
                        ),
                        if(!paymentProvider.isLoading)
                        if(paymentProvider.payments.isEmpty)
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Center(
                                  child: Text("No Payment Found, Try to change the filters"),
                                ),
                              ],
                            ),
                          ),
                        Expanded(
                          child: NotificationListener<ScrollNotification>(
                            onNotification: (ScrollNotification scrollInfo) {
                              if (scrollInfo.metrics.pixels ==
                                  scrollInfo.metrics.maxScrollExtent) {
                                paymentProvider.fetchPayments(loadMore: true);
                              }
                              return true;
                            },
                            child: ListView.builder(
                              itemCount: paymentProvider.payments.length + 1,
                              controller: _scrollController,
                              physics: AlwaysScrollableScrollPhysics(),
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (context, index) {
                                if (index < paymentProvider.payments.length) {
                                  final payment =
                                      paymentProvider.payments[index];

                                  return PaymentItemWidget(payment: payment);
                                } else {
                                  return paymentProvider.isLoading
                                      ? Padding(
                                          padding: const EdgeInsets.all(16.0),
                                          child: Center(
                                              child:
                                                  CircularProgressIndicator()),
                                        )
                                      : const SizedBox();
                                }
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Center(
                            child: Text(
                              'showingFooter'.tr(args: [paymentProvider.payments.length.toString(),paymentProvider.total.toString()]),
                              style: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
          Container(
              color: getCardColor(context),
              child: const Divider(
                height: 2,
              )),
        ],
      ),
    );
  }

 Widget getDateItemSelection(
     {
      required String title,
      required void Function(int? from, int? to, String title) onTapDate,
      required int? count,
       required String selected,

     }){

   DateTime now = DateTime.now();
   DateTime? dateFrom;
   DateTime? dateTo;

   if(title=="Today"){
     dateFrom = DateTime(now.year, now.month, now.day);
     dateTo = dateFrom.add(Duration(days: 1)).subtract(Duration(milliseconds: 1));
   }else if(title=="Tomorrow"){
     dateFrom = DateTime(now.year, now.month, now.day).add(Duration(days: 1));
     dateTo = dateFrom.add(Duration(days: 1)).subtract(Duration(milliseconds: 1));
   }else if(title=="Yesterday"){
     dateFrom = DateTime(now.year, now.month, now.day).subtract(Duration(days: 1));
     dateTo = dateFrom.subtract(Duration(milliseconds: 1));
   }else if(title=="This Month"){
     dateFrom = DateTime(now.year, now.month, 1);
     dateTo = (now.month < 12)
         ? DateTime(now.year, now.month + 1, 1).subtract(Duration(milliseconds: 1))
         : DateTime(now.year + 1, 1, 1).subtract(Duration(milliseconds: 1));
   }else if(title=="This Year"){
     dateFrom = DateTime(now.year, 1, 1);
     dateTo = DateTime(now.year + 1, 1, 1).subtract(Duration(milliseconds: 1));
   }else{
     dateFrom = null;
     dateTo = null;
   }


    bool isSelected = (selected == title);

    return  GestureDetector(
      onTap: () {


          onTapDate(dateTimeToSeconds(dateFrom),dateTimeToSeconds(dateTo),title);

      },
      child: Container(
        width:
        MediaQuery.of(context).size.width / 5,
        decoration: BoxDecoration(
            color: isSelected
                ? black
                : Colors.transparent,
            borderRadius: const BorderRadius.only(),
            border: Border.all(
                color: isSelected
                    ? black
                    : getDividerColor(context),
                width: 1,
                strokeAlign:
                BorderSide.strokeAlignInside)),
        padding: const EdgeInsets.symmetric(
            horizontal: 2, vertical: 8),
        child: Center(
          child: Column(
            children: [
              Text(
                title.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                    color:isSelected
                        ? getCardColor(context)
                        : black,
                    fontSize: 12,
                    fontWeight: FontWeight.w500),
              ),
              const Divider(),
              Text(
                count?.toString()??"0",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: isSelected
                        ? getCardColor(context)
                        : black,
                    fontSize: 12,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );


 }

  Widget getPaymentStatusItemSelection(
      {required bool isSelected,
      PaymentStatus? status,
      required int flex,
      void Function()? onTap}) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
                color: isSelected ? black : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: isSelected ? black : getDividerColor(context),
                    width: 1,
                    strokeAlign: BorderSide.strokeAlignInside)),
            padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
            child: Center(
              child: Column(
                children: [
                  Text(
                    status?.displayName ?? "All Status",
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        color: isSelected ? getCardColor(context) : black,
                        fontSize: 10,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ),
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
                'Export to CSV',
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
                'Import CSV',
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

  void showOptionsPopupMenu(BuildContext context) {
    // final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'Info',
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
              child: const Text(
                'Delete',
                style: TextStyle(
                    color: Colors.red,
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
                'Edit',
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

  Widget getPaymentMethodItem(
      {required PaymentMethod current,
      required PaymentMethod? selected,
      required void Function() onTap}) {
    bool isSelected = current.name == (selected?.name ?? "All Types");

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: isSelected ? black : Colors.transparent,
            borderRadius: const BorderRadius.only(),
            border: Border.all(
                color: isSelected ? black : getDividerColor(context),
                width: 1,
                strokeAlign: BorderSide.strokeAlignInside)),
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        child: Center(
          child: Column(
            children: [
              Text(
                "${current.name.isEmpty ? "Others" : current.name} (${current.count})",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: isSelected ? getCardColor(context) : black,
                    fontSize: 10,
                    fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PaymentItemWidget extends StatefulWidget {
  PaymentModel payment;

  PaymentItemWidget({super.key, required this.payment});

  @override
  State<PaymentItemWidget> createState() => _PaymentItemWidgetState();
}

class _PaymentItemWidgetState extends State<PaymentItemWidget> {
  @override
  Widget build(BuildContext context) {
    PaymentModel paymentModel = widget.payment;
    print(paymentModel.status);
    print(paymentModel.paymentStatus);
    AppointmentStatus? status = appointmentStatusList
        .where((element) => element.label.toLowerCase() == paymentModel.status)
        .firstOrNull;

    final appointmentProvider = Provider.of<AppointmentProvider>(context);
    LocationModel? location = appointmentProvider.locations
        .where((element) => element.id == paymentModel.locationId)
        .firstOrNull;
    ServiceModel? service = appointmentProvider.services
        .where((element) => element.id == paymentModel.serviceId)
        .firstOrNull;
    StaffModel? staff = appointmentProvider.staffs
        .where((element) => element.id == paymentModel.staffId)
        .firstOrNull;
    CustomerModel? customer = appointmentProvider.customers
        .where((element) => element.id == paymentModel.customerId)
        .firstOrNull;

    print(location?.image ?? "No");
    print(service?.image ?? "No");
    print(staff?.profileImage ?? "No");

    String? servicePrice = paymentModel.prices
        .where((element) => element.uniqueKey == "service_price")
        .firstOrNull
        ?.price;
    String? serviceExtra = paymentModel.prices
        .where((element) => element.uniqueKey == "service_extra")
        .firstOrNull
        ?.price;
    String? discount = paymentModel.prices
        .where((element) => element.uniqueKey == "discount")
        .firstOrNull
        ?.price;
    String? tax = paymentModel.prices
        .where((element) => element.uniqueKey == "tax-1")
        .firstOrNull
        ?.price;

    double total = (double.tryParse(servicePrice ?? "") ?? 0.00) +
        (double.tryParse(serviceExtra ?? "") ?? 0.00) -
        (double.tryParse(discount ?? "") ?? 0.00);
    double totalWithTax = total + (double.tryParse(tax ?? "") ?? 0.00);
    double paidAmount =
        (double.tryParse(paymentModel.paidAmount ?? "0.00") ?? 0.00);
    double dueAmount = (totalWithTax -
        (double.tryParse(paymentModel.paidAmount ?? "0.00") ?? 0.00));

    PaymentStatus? paymentStatusExtension =
        PaymentStatusExtension.fromString(paymentModel.paymentStatus);

    return GestureDetector(
      onTap: (){
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) =>  PaymentInfoSheet(location:location,service:service,staff:staff,customer:customer,paymentModel:paymentModel),
        );
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(service?.name ?? "Unknown Service",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            color: getTextColor(context),
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      children: [
                        // Image.asset("assets/images/icons/status/approved.png",height: 20,width:20,),
                        Image.asset(
                          status?.iconPath ??
                              "assets/images/icons/status/waiting.png",
                          height: 17,
                          width: 17,
                        ),
                        SizedBox(
                          width: 4,
                        ),
                        Expanded(
                          child: Text(
                            customer?.firstName ?? "Unknown Customer",
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 5,),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("${totalWithTax.toStringAsFixed(2)} (SAR)",
                        style: TextStyle(
                            color: paymentStatusExtension.color,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),

                    //  Text("(SAR)",style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.bold)),

                    SizedBox(
                      height: 5,
                    ),
                    Text(
                        formatSecondsToDateTimeString(paymentModel.startsAt ?? 0),
                        style: TextStyle(
                            color: Colors.blueGrey,
                            fontSize: 12,
                            fontWeight: FontWeight.w400)),
                    // Text("AM 12:00:00 20/9/2023",style: TextStyle(color: Colors.blueGrey,fontSize: 12,fontWeight: FontWeight.w400)),
                  ],
                ),
              ),
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 8),
                    decoration:
                        BoxDecoration(color: paymentStatusExtension.color),
                    child: Text(
                      paymentStatusExtension.displayName,
                      style: TextStyle(
                          fontSize: 10,
                          color: getCardColor(context),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // showDownloadSheet();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: Container(
                        child: Image.asset(
                          "assets/images/ellipsis.png",
                          height: 18,
                          width: 22,
                          color: black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          const Divider(
            height: 1,
            thickness: 1,
            color: Colors.black54,
          ),
          const SizedBox(
            height: 10,
          ),
        ],
      ),
    );
  }
}

class MyFilterBottomSheet extends StatefulWidget {
  const MyFilterBottomSheet({super.key});

  @override
  _MyFilterBottomSheetState createState() => _MyFilterBottomSheetState();
}

class _MyFilterBottomSheetState extends State<MyFilterBottomSheet> {
  String selectedDate = 'Date1';
  String selectedService = 'Service1';
  String selectedCustomer = 'Customer1';
  String selectedStaff = 'Staff1';
  String selectedStatus = 'Status1';
  String selectedFilter = 'Filter1';

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                "Filters",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              for (var filter in [
                'Date',
                'Service',
                'Customer',
                'Staff',
                'Status',
                'Filter',
              ]) ...[
                const SizedBox(height: 8),
                buildDropdown(
                    filter, getFilterItems(filter), getSelectedValue(filter)),
              ],
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Handle cancel button
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      // Handle done button
                      print('Selected Date: $selectedDate');
                      print('Selected Service: $selectedService');
                      print('Selected Customer: $selectedCustomer');
                      print('Selected Staff: $selectedStaff');
                      print('Selected Status: $selectedStatus');
                      print('Selected Filter: $selectedFilter');
                      Navigator.pop(context);
                    },
                    child: const Text('Done'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDropdown(String label, List<String> items, String selectedValue) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(width: 15),
        DropdownButton<String>(
          value: selectedValue,
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                updateSelectedValue(label, newValue);
              });
            }
          },
          items: items.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
        ),
      ],
    );
  }

  void updateSelectedValue(String filter, String newValue) {
    switch (filter) {
      case 'Date':
        selectedDate = newValue;
        break;
      case 'Service':
        selectedService = newValue;
        break;
      case 'Customer':
        selectedCustomer = newValue;
        break;
      case 'Staff':
        selectedStaff = newValue;
        break;
      case 'Status':
        selectedStatus = newValue;
        break;
      case 'Filter':
        selectedFilter = newValue;
        break;
    }
  }

  List<String> getFilterItems(String filter) {
    switch (filter) {
      case 'Date':
        return ['Date1', 'Date2', 'Date3'];
      case 'Service':
        return ['Service1', 'Service2', 'Service3'];
      case 'Customer':
        return ['Customer1', 'Customer2', 'Customer3'];
      case 'Staff':
        return ['Staff1', 'Staff2', 'Staff3'];
      case 'Status':
        return ['Status1', 'Status2', 'Status3'];
      case 'Filter':
        return ['Filter1', 'Filter2', 'Filter3'];
      default:
        return [];
    }
  }

  String getSelectedValue(String filter) {
    switch (filter) {
      case 'Date':
        return selectedDate;
      case 'Service':
        return selectedService;
      case 'Customer':
        return selectedCustomer;
      case 'Staff':
        return selectedStaff;
      case 'Status':
        return selectedStatus;
      case 'Filter':
        return selectedFilter;
      default:
        return '';
    }
  }
}
