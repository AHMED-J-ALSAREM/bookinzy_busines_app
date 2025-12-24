import 'package:bookinzy/api/get_payments_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/appointments/main_menu_appointments.dart';
import 'package:bookinzy/dashboard/appointments/new_appointment/new_appointment.dart';
import 'package:bookinzy/dashboard/clients/main_menu_clients.dart';
import 'package:bookinzy/dashboard/more/payments/more_payments.dart';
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

import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MoreDashboard extends StatefulWidget {
  const MoreDashboard({super.key});

  @override
  _MoreDashboardState createState() => _MoreDashboardState();
}

class _MoreDashboardState extends State<MoreDashboard> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController businessNameController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  late PageController _pageController;

  int _currentPage = 0;

  final List<ChartData> bookingsData = [
    ChartData(DateTime(2023, 11, 1), 30),
    ChartData(DateTime(2023, 11, 2), 25),
    ChartData(DateTime(2023, 11, 3), 35),
    ChartData(DateTime(2023, 11, 4), 28),
    ChartData(DateTime(2023, 11, 5), 40),
    ChartData(DateTime(2023, 11, 6), 18),
    ChartData(DateTime(2023, 11, 7), 32),
    ChartData(DateTime(2023, 11, 8), 26),
  ];

  final List<ChartData> customersData = [
    ChartData(DateTime(2023, 11, 1), 20),
    ChartData(DateTime(2023, 11, 2), 22),
    ChartData(DateTime(2023, 11, 3), 25),
    ChartData(DateTime(2023, 11, 4), 28),
    ChartData(DateTime(2023, 11, 5), 30),
  ];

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

  PaymentMethod? selectedPaymentMethod;

  int selectedTab = 0;

  @override
  void initState() {
    super.initState();

    resetFiltersAndLoad();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void resetFiltersAndLoad() {
    Future.microtask(() {
      final paymentProvider = Provider.of<PaymentProvider>(context, listen: false);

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
  List<ChartData> _getChartDataByTab(int index, List<PaymentModel> paymentList) {
    if (index == 0) return getBookingChartData(paymentList);
    if (index == 1) return convertPaymentsToChartData(paymentList); // transaction
    // Add customer logic later
    return getCustomerChartData();
  }

  List<ChartData> getBookingChartData(List<PaymentModel> payments) {
    if (payments.isEmpty) return [];

    // Convert all startsAt to DateTime
    final validStartDates = payments
        .map((p) {
      print(p.startsAt);

      return DateTime.fromMillisecondsSinceEpoch(p.startsAt * 1000);})
        .toList();

    // Find latest start date
    final latestDate = validStartDates.reduce((a, b) => a.isAfter(b) ? a : b);
    final fromDate = DateTime(latestDate.year, latestDate.month, latestDate.day).subtract(Duration(days: 6));

    // Count bookings per date
    final Map<DateTime, int> bookingCounts = {};

    for (final start in validStartDates) {
      final date = DateTime(start.year, start.month, start.day);
      if (date.isBefore(fromDate) || date.isAfter(latestDate)) continue;

      bookingCounts.update(date, (value) => value + 1, ifAbsent: () => 1);
    }

    // Fill missing dates with 0
    for (int i = 0; i < 7; i++) {
      final date = fromDate.add(Duration(days: i));
      bookingCounts.putIfAbsent(date, () => 0);
    }

    final sortedEntries = bookingCounts.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return sortedEntries
        .map((e) => ChartData(e.key, e.value.toDouble()))
        .toList();
  }


  List<ChartData> convertPaymentsToChartData(List<PaymentModel> payments) {
    if (payments.isEmpty) return [];

    // Find the latest payment date
    final latestDate = payments.map((p) => p.createdAt).reduce((a, b) => a.isAfter(b) ? a : b);
    final fromDate = latestDate.subtract(Duration(days: 6));

    // Group by day
    final Map<DateTime, double> dailyTotals = {};

    for (final payment in payments) {
      if (payment.createdAt.isBefore(fromDate) || payment.createdAt.isAfter(latestDate)) continue;

      final date = DateTime(payment.createdAt.year, payment.createdAt.month, payment.createdAt.day);
      final amount = double.tryParse(payment.paidAmount.replaceAll(',', '')) ?? 0.0;

      dailyTotals.update(date, (existing) => existing + amount, ifAbsent: () => amount);
    }

    // Ensure all 7 days are represented (even if 0)
    for (int i = 0; i < 7; i++) {
      final date = DateTime(fromDate.year, fromDate.month, fromDate.day).add(Duration(days: i));
      dailyTotals.putIfAbsent(date, () => 0.0);
    }

    final sortedEntries = dailyTotals.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return sortedEntries.map((e) => ChartData(e.key, e.value)).toList();
  }

  List<ChartData> getCustomerChartData() {

    final appointmentProvider = Provider.of<AppointmentProvider>(context,listen: true);
    appointmentProvider.fetchCustomers();

    List<CustomerModel>? customers = appointmentProvider.customers;

    if (customers.isEmpty) return [];

    // Get the latest created date from customers, ignoring null or empty created_at values
    final latestDate = customers
        .where((c) => c.createdAt != null && c.createdAt.isNotEmpty) // Filter out null or empty values
        .map((c) => DateTime.parse(c.createdAt!)) // Parse the created_at string safely
        .reduce((a, b) => a.isAfter(b) ? a : b).subtract(Duration(days: 0));

    // Calculate the date 7 days before the latest date
    final fromDate = latestDate.subtract(Duration(days: 7));

    final Map<DateTime, int> customerCounts = {};

    // Count customers created for each day, safely handling null or empty created_at
    for (final customer in customers) {
      if (customer.createdAt == null || customer.createdAt.isEmpty) continue; // Skip invalid dates
      final createdAt = DateTime.parse(customer.createdAt!);

      // Skip customers created outside the desired date range
      if (createdAt.isBefore(fromDate) || createdAt.isAfter(latestDate)) continue;

      final date = DateTime(createdAt.year, createdAt.month, createdAt.day);
      customerCounts.update(date, (existing) => existing + 1, ifAbsent: () => 1);
    }

    // Fill missing days with 0
    for (int i = 0; i < 7; i++) {
      final date = fromDate.add(Duration(days: i));
      customerCounts.putIfAbsent(date, () => 0);
    }

    // Sort the data by date
    final sorted = customerCounts.entries.toList()..sort((a, b) => a.key.compareTo(b.key));

    // Map the data into ChartData format
    return sorted.map((e) => ChartData(e.key, e.value.toDouble())).toList();
  }


  Widget _buildGraphCard(String title, Color color, int type) {
    final paymentProvider = Provider.of<PaymentProvider>(context, listen: true);

    final List<ChartData> data = _getChartDataByTab(selectedTab,paymentProvider.payments);
       // title == 'Bookings' ? bookingsData : customersData;

    return Card(
      margin: EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    color: color, fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            SizedBox(
              height: 220,
              child: SfCartesianChart(
                enableAxisAnimation: true,
                primaryXAxis: DateTimeAxis(
                  intervalType: DateTimeIntervalType.days,
                  interval: 1,
                  dateFormat: DateFormat('d'), // Show day number (e.g., 18, 19)
                  labelRotation: 0,
                  labelAlignment: LabelAlignment.center,
                  axisLabelFormatter: (AxisLabelRenderDetails details) {
                    final date = details.value;
                    final dateTime = DateTime.fromMillisecondsSinceEpoch(date.toInt());
                    final day = DateFormat('d').format(dateTime);
                    final isFirstOfMonth = dateTime.day == 1;
                    final showMonth = dateTime.day == 1 || dateTime.day == 18;

                    return ChartAxisLabel(
                      showMonth ? '$day\n${DateFormat('MMMM, yyyy').format(dateTime)}' : '${day}th',
                      TextStyle(fontSize: 10),
                    );
                  },
                  majorGridLines: MajorGridLines(width: 0),
                ),
                primaryYAxis: () {
                  if (data.isEmpty) {
                    return NumericAxis(
                      majorGridLines: MajorGridLines(width: 1),
                      labelStyle: TextStyle(fontSize: 12),
                      decimalPlaces: 0,
                      labelFormat: '{value}',
                      edgeLabelPlacement: EdgeLabelPlacement.shift,
                    );
                  }
                  final maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);
                  if (maxValue < 5) {
                    return NumericAxis(
                      majorGridLines: MajorGridLines(width: 1),
                      labelStyle: TextStyle(fontSize: 12),
                      decimalPlaces: 0,
                      maximum: 5,
                      labelFormat: '{value}',
                      edgeLabelPlacement: EdgeLabelPlacement.shift,
                    );
                  }
                  return NumericAxis(
                    majorGridLines: MajorGridLines(width: 1),
                    labelStyle: TextStyle(fontSize: 12),
                    decimalPlaces: 0,
                    labelFormat: '{value}',
                    edgeLabelPlacement: EdgeLabelPlacement.shift,
                  );
                }(),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <CartesianSeries<ChartData, DateTime>>[
                  if (type == 0) ...[
                    // Line chart for Bookings
                    LineSeries<ChartData, DateTime>(
                      dataSource: data,
                      xValueMapper: (ChartData data, _) => data.date,
                      yValueMapper: (ChartData data, _) => data.value ?? 0,
                      color: color,
                      width: 0.9,
                      markerSettings: MarkerSettings(
                        isVisible: true,
                        shape: DataMarkerType.circle,
                        height: 6,
                        width: 6,
                      ),
                      animationDuration: 1500,
                    ),
                    AreaSeries<ChartData, DateTime>(
                      dataSource: data,
                      xValueMapper: (ChartData data, _) => data.date,
                      yValueMapper: (ChartData data, _) => data.value ?? 0,
                      color: color.withOpacity(0.1),
                      borderColor: color,
                      borderWidth: 2,
                    ),
                  ] else ...[
                    // Column chart for Customers
                    ColumnSeries<ChartData, DateTime>(
                      dataSource: data,
                      xValueMapper: (ChartData data, _) => data.date,
                      yValueMapper: (ChartData data, _) => data.value ?? 0,
                      color: color,
                      width: 0.95, // Slightly thinner than 0.8 to allow spacing
                      spacing: 0.1, // Enough to separate bars
                      animationDuration: 1000,
                    /*  dataLabelSettings: DataLabelSettings(
                        isVisible: true,
                        labelAlignment: ChartDataLabelAlignment.top,
                        textStyle: TextStyle(fontSize: 10),
                      ),*/
                    ),
                  ],
                ],
                plotAreaBorderWidth: 0,
                borderWidth: 0,
              ),
            ),
            SizedBox(height: 2),
            Center(
              child: Text((data.isNotEmpty?DateFormat('MMMM, yyyy').format(data.first.date):""),
                  style: TextStyle(
                      color: color, fontSize: 14, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(IconData icon, String label, VoidCallback onPressed) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onPressed,
          child: CircleAvatar(
            radius: 30,
            backgroundColor: getCardColor(context),
            child: Icon(
              icon,
              color: Colors.black,
              size: 24,
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildBookingsTabContent() {


    final paymentProvider = Provider.of<PaymentProvider>(context, listen: true);

    return ListView.builder(
      itemCount:( paymentProvider.payments.length>5?5: paymentProvider.payments.length)+1,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        if (index < (paymentProvider.payments.length>5?5:paymentProvider.payments.length)) {
          final payment =
          paymentProvider.payments[index];

          return AppointmentItemWidget(payment: payment);
        } else {
          return paymentProvider.isLoading
              ? Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
                child:
                CircularProgressIndicator()),
          )
              :  Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(top: 0.0, left: 0.0),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>MainMenuAppointments()));
                },
                child: Text(
                  'viewMore'.tr(),
                  style: TextStyle(
                    color: getCardColor(context),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
    return ListView(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.all(8.0),
      children: [
        _buildBookingTile(
            'Body care',
            'Saleh Ahmed',
            'New Booking',
            'AM 04:01 26/11/2023',
            'assets/images/icons/status/approved.png'),
        Divider(
          // Add this
          color: Colors.black,
          thickness: 1,
          height: 5,
        ),
        _buildBookingTile1(
            'Body care',
            'Saleh Ahmed',
            'Booking status changed',
            'AM 04:01 26/11/2023',
            'assets/images/icons/status/pending.png'),
        Divider(
          // Add this
          color: Colors.black,
          thickness: 1,
          height: 5,
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Padding(
            padding: EdgeInsets.only(top: 0.0, left: 0.0),
            child: TextButton(
              onPressed: () {},
              child: Text(
                'viewMore'.tr(),
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionsTabContent() {
    final paymentProvider = Provider.of<PaymentProvider>(context, listen: true);

    return ListView.builder(
      itemCount:( paymentProvider.payments.length>5?5: paymentProvider.payments.length)+1,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        if (index < (paymentProvider.payments.length>5?5:paymentProvider.payments.length)) {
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
              :  Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(top: 0.0, left: 0.0),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>MorePayments()));
                },
                child: Text(
                  'viewMore'.tr(),
                  style: TextStyle(
                    color: getCardColor(context),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0.0, horizontal: 2.0),
      child: Container(
        color: getCardColor(context),
        child: ListView(
          padding: EdgeInsets.all(8.0),
          children: [
            _buildTransactionTile(
                'Body care',
                'Saleh Ahmed',
                '375.00 ',
                '(SAR)',
                'AM 04:01 26/11/2023',
                'assets/images/icons/status/approved.png'),
            Divider(
              // Add this
              color: Colors.black,
              thickness: 1,
              height: 5,
            ),
            _buildTransactionTile1(
                'Body care',
                'Saleh Ahmed',
                '375.00',
                ' (SAR)',
                'AM 04:01 26/11/2023',
                'assets/images/icons/status/pending.png'),
            Divider(
              // Add this
              color: Colors.black,
              thickness: 1,
              height: 5,
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.only(top: 0.0, left: 0.0),
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'viewMore'.tr(),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomersTabContent() {


    final appointmentProvider = Provider.of<AppointmentProvider>(context,listen: true);

    List<CustomerModel>? customers = appointmentProvider.customers;
    return ListView.builder(
      itemCount:(customers.length>5?5: customers.length)+1,
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        if (index < (customers.length>5?5:customers.length)) {
          final customer =
          customers[index];

          return CustomerItemWidget(e:customer,showMenuButton: false,);
        } else {
          return Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.only(top: 0.0, left: 0.0),
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(CupertinoPageRoute(builder: (context)=>MainMenuClients()));
                },
                child: Text(
                  'viewMore'.tr(),
                  style: TextStyle(
                    color: getCardColor(context),
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        }
      },
    );
  }

  Widget _buildBookingTile(String service, String customer, String status,
      String time, String iconPath) {
    bool showTime = true;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Row(
          children: [
            // First column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Image.asset(
                        iconPath,
                        width: 20,
                        height: 20,
                      ),
                      SizedBox(width: 4),
                      Text(
                        customer,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Second column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showTime)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: getCardColor(context),
                            fontSize: 10),
                      ),
                    ),
                  SizedBox(height: 4),
                  if (showTime)
                    Text(
                      time,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold),
                    ),
                ],
              ),
            ),
            // Third column
            IconButton(
              icon: Icon(Icons.remove_red_eye),
              onPressed: () {
                setState(() {
                  showTime = !showTime;
                });
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildBookingTile1(String service, String customer, String status,
      String time, String iconPath) {
    bool showTime = true;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Row(
          children: [
            // First column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Image.asset(
                        iconPath,
                        width: 16,
                        height: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        customer,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Second column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showTime)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: getCardColor(context),
                            fontSize: 10),
                      ),
                    ),
                  SizedBox(height: 4),
                  if (showTime)
                    Text(
                      time,
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold),
                    ),
                ],
              ),
            ),
            // Third column
            IconButton(
              icon: Icon(Icons.remove_red_eye),
              onPressed: () {
                setState(() {
                  showTime = !showTime;
                });
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTransactionTile(String service, String customer, String statusP,
      String status, String time, String iconPath) {
    bool showTime = true;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Row(
          children: [
            // First column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Image.asset(
                        iconPath,
                        height: 20,
                        width: 20,
                      ),
                      SizedBox(width: 4),
                      Text(
                        customer,
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Second column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (showTime)
                        Text(
                          statusP,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[400]),
                        ),
                      Text(
                        status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: 2,
                      ),
                      Image.asset(
                        'assets/images/icons/status/approved.png',
                        height: 18,
                        width: 18,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  if (showTime)
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                ],
              ),
            ),
            // Third column
            IconButton(
              icon: Icon(Icons.remove_red_eye),
              onPressed: () {
                setState(() {
                  showTime = !showTime;
                });
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildTransactionTile1(String service, String customer, String statusP,
      String status, String time, String iconPath) {
    bool showTime = true;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Row(
          children: [
            // First column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Image.asset(
                        iconPath,
                        height: 16,
                        width: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        customer,
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Second column
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (showTime)
                        Text(
                          statusP,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[400]),
                        ),
                      Text(
                        status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: 4,
                      ),
                      Image.asset(
                        'assets/images/icons/status/cancelled.png',
                        height: 14,
                        width: 14,
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  if (showTime)
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                ],
              ),
            ),
            // Third column
            IconButton(
              icon: Icon(Icons.remove_red_eye),
              onPressed: () {
                setState(() {
                  showTime = !showTime;
                });
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildBorderedTab(String label) {
    return Container(
      height: 40,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(

      ),
      alignment: Alignment.center,
      child: ClipRect(
          child: Tab(
              child: Text(label,
                  style:
                      TextStyle(fontSize: 14, fontWeight: FontWeight.bold)))),
    );
  }

  Widget _buildBorderedSubTab(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: Text(label,
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final paymentProvider = Provider.of<PaymentProvider>(context, listen: true);

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      appBar: AppBar(
        title:Text(
          'dashboard'.tr(),
          style: appFont(context,
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: getTextColor(context)),
        ),
        shape: LinearBorder.bottom(side: BorderSide(color: Colors.black26,width: 0.8)),
        actions: [
          GestureDetector(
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
          )
        ],

      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 10,
            ),

            Padding(
              padding: EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('yourBalance'.tr(), style: TextStyle(color: Colors.black54,)),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Baseline(
                        baseline: 24.0,
                        baselineType: TextBaseline.alphabetic,
                        child: Text(
                          'SAR',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                      SizedBox(width: 2),
                      Text(
                        '402.14',
                        style:
                            TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Graphs Section
            SizedBox(
              height: 350,
              child: PageView(
                controller: _pageController,
                onPageChanged: (page) {
                  setState(() {
                    _currentPage = page;
                  });
                },
                children: [
                  _buildGraphCard(["bookings".tr(),"payments".tr(),"customers".tr()][selectedTab], primaryColor,0),
                  _buildGraphCard(["bookings".tr(),"payments".tr(),"customers".tr()][selectedTab], primaryColor,1),
                //  _buildGraphCard('Customers', primaryColor),
                ],
              ),
            ),
            /*
                DotsIndicator(
                  dotsCount: 2,
                  position: _currentPage,
                  decorator: DotsDecorator(
                    color: Colors.black54,
                    activeColor: Colors.blue,
                  ),
                ),
            */
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildIcon(Icons.add, 'newBooking'.tr(), () {
                    Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewAppointmentScreen()));

                  }),
                  _buildIcon(Icons.search, 'search'.tr(), () {
                    Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>MainMenuAppointments()));

                  }),
                  _buildIcon(Icons.people, 'sales'.tr(), () {
                    Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>MorePayments()));

                  }),
                  /*
                      _buildIcon(Icons.account_balance_wallet, 'Wallet', () {}),
                      _buildIcon(Icons.more_horiz, 'More', () {}),
                  */
                ],
              ),
            ),

            // Tabs Section
            Container(
              //color: Colors.grey[200],
              child: DefaultTabController(
                length: 3,
                child: Column(
                  children: [
                    Container(
                      height: 42,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey, width: 1),
                      ),
                      child: TabBar(
                        labelColor: getCardColor(context),
                        unselectedLabelColor: Colors.grey,
                        onTap: (int e){
                          setState(() {

                            selectedTab = e;
                          });
                        },
                        labelStyle: TextStyle(fontWeight: FontWeight.bold),
                        unselectedLabelStyle:
                            TextStyle(fontWeight: FontWeight.normal),
                        indicator: BoxDecoration(
                          color: primaryColor,
                          border: Border.all(color: primaryColor, width: 1),
                        ),
                        labelPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                        tabs: [
                          _buildBorderedTab('bookings'.tr()),
                          _buildBorderedTab('transactions'.tr()),
                          _buildBorderedTab('customers'.tr()),
                        ],
                      ),
                    ),
                    [ _buildBookingsTabContent(),
                      _buildTransactionsTabContent(),
                      _buildCustomersTabContent(),][selectedTab]

                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Divider(),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}


class AppointmentItemWidget extends StatefulWidget {
  PaymentModel payment;

  AppointmentItemWidget({super.key, required this.payment});

  @override
  State<AppointmentItemWidget> createState() => _AppointmentItemWidgetState();
}

class _AppointmentItemWidgetState extends State<AppointmentItemWidget> {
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
                    Text(status?.label??"Waiting",
                        style: TextStyle(
                            color: primaryColor,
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



class ChartData {
  final DateTime date;
  final double value;

  ChartData(this.date, this.value);
}
