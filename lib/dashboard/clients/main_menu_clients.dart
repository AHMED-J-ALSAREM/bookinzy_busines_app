import 'package:bookinzy/api/customers/delete_customer_api.dart';
import 'package:bookinzy/api/customers/get_customers_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:bookinzy/dashboard/clients/client_details.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MainMenuClients extends StatefulWidget {
  const MainMenuClients({super.key});

  @override
  _MainMenuClientsState createState() => _MainMenuClientsState();
}

class _MainMenuClientsState extends State<MainMenuClients> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final int _currentIndex = 0;
  List<CustomerModel>? _customers;

  Future<void> getCustomers() async {
    _customers = await getCustomersApi();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    getCustomers();
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              Flexible(
                child: Text("add".tr(), 
                    overflow: TextOverflow.ellipsis,
                    style: appFont(context, fontSize: 16, color: getCardColor(context))),
              ),
              SizedBox(
                width: 3,
              ),
              Icon(Icons.add, size: 26, color: getCardColor(context))
            ],
          ),
        ),
      ),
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
                          color: getIconColor(context),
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
                          child:                           Text(
                            'clientsList'.tr(),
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
                              color: getIconColor(context),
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
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: RefreshIndicator(
                      onRefresh: () async {
                        await getCustomers();
                      },
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                'clientsListSubtitle'.tr(),
                                style: appFont(context,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    color: getTextColor(context)),
                              ),
                            ),
                            const SizedBox(
                              height: 15,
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
                                        hintText:
                                            'clientsSearchHint'.tr(),
                                        hintStyle: appFont(context,
                                            fontSize: 14,
                                            fontWeight: FontWeight.normal,
                                            color: getSecondaryTextColor(context)),
                                        prefixIcon: Icon(
                                          Icons.search,
                                          color: getIconColor(context),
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
                                            color: darkGrey,
                                            width: 0.6,
                                          ),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide:  BorderSide(
                                            color: darkGrey,
                                            width: 0.6,
                                          ),
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide:  BorderSide(
                                            color: darkGrey,
                                            width: 0.6,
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
                                    showSortSheet();
                                  },
                                  child: Container(
                                    height: 50,
                                    width: 50,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: darkGrey,
                                          width: 0.6,
                                          strokeAlign:
                                              BorderSide.strokeAlignInside,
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
                            Row(
                              children: [
                                SizedBox(
                                  width: 70,
                                  child: Text(
                                    "customer".tr(),
                                    style: appFont(context,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: getTextColor(context)),
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Text(
                                    'name'.tr(),
                                    style: appFont(context,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: getTextColor(context)),
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Container(
                                  width: 120,
                                  padding: EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 8),
                                  child: Text(
                                    "createdAt".tr(),
                                    style: appFont(context,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: getTextColor(context)),
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            ...?_customers?.map((e) {
                              return CustomerItemWidget(e:e,onTap:(){
                                showCustomerOptionsSheet(
                                    delete: () async {
                                      await deleteCustomerApi(customerId: e.id!);
                                      getCustomers();
                                    },
                                    onEditPressed: () async {
                                      bool? cv = await Navigator.of(context).push(CupertinoPageRoute(
                                          builder: (context) => AddClientScreen(
                                            customerModel: e,
                                          )));
                                      if (cv == true) {
                                        getCustomers();
                                      }
                                      Navigator.pop(context);
                                    },
                                    customer: e, context: context);
                              },showMenuButton: true,);
                            })
                          ],
                        ),
                      ),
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
                color: getDividerColor(context),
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
                'Export to CSV',
                style: appFont(context,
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
                style: appFont(context,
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
              style: appFont(context,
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
                    style: appFont(context,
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
                style: appFont(context,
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
                style: appFont(context,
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
                style: appFont(context,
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
                style: appFont(context,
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
                style: appFont(context,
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
                style: appFont(context,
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
              style: appFont(context,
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

void showCustomerOptionsSheet(
    {required Future Function() delete, required CustomerModel customer, required BuildContext context, required void Function() onEditPressed}) {
  showCupertinoModalPopup(
    context: context,
    builder: (context) {
      return CupertinoActionSheet(
        actions: <Widget>[
          CupertinoActionSheetAction(
            child: Text(
              'Delete',
              style: appFont(context,
                  color: Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
            onPressed: () async {
              await showModalBottomSheet(
                context: context,
                builder: (context) {
                  return SwipeableButtonSheet(delete: delete);
                },
              );
              Navigator.pop(context);
            },
          ),
          CupertinoActionSheetAction(
            onPressed: onEditPressed,
            child: Text(
              'Edit',
              style: appFont(context,
                  color: getTextColor(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            'Close',
            style: appFont(context,
                color: getTextColor(context),
                fontSize: 18,
                fontWeight: FontWeight.w600),
          ),
        ),
      );
    },
  );
}

class CustomerItemWidget extends StatelessWidget {

  CustomerModel e;
  bool showMenuButton;
  void Function()? onTap;
  CustomerItemWidget({required this.e,this.onTap,required this.showMenuButton,super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.of(context).push(
                CupertinoPageRoute(
                    builder: (context) =>
                        ClientDetail(customerModel:e)));
          },
          child: Row(
            children: [

              CircularAvatar(radius: 30,url: e.profileImage,),
              const SizedBox(
                width: 20,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      "${e.firstName ?? ""} ${e.lastName ?? ""}",
                      style: appFont(context,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                      textAlign: TextAlign.start,
                    ),
                    Text(
                      e.email ?? "",
                      style: appFont(context,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: getTextColor(context)),
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Container(
                padding: EdgeInsets.symmetric(
                    vertical: 5, horizontal: 8),
                decoration: BoxDecoration(
                    color: getTextColor(context).withOpacity(0.7)),
                child: Text(
                  formatSecondsToDateString(dateTimeToSeconds(DateTime.tryParse(e.createdAt??"uu")??DateTime.utc(2000))),
                  style: appFont(context,
                      fontSize: 10,
                      color: getCardColor(context),
                      fontWeight: FontWeight.bold),
                ),
              ),
              if(showMenuButton)
              GestureDetector(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    child: Image.asset(
                      "assets/images/ellipsis.png",
                      height: 16,
                      width: 16,
                      color: black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 5,
        ),
        Divider(),
        SizedBox(
          height: 5,
        ),
      ],
    );
  }
}

