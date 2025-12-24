import 'package:bookinzy/api/location/deletelocation.dart';
import 'package:bookinzy/api/location/getlocations.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/more/business_settings/add_location.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class LocationSettings extends StatefulWidget {
  const LocationSettings({super.key});

  @override
  _LocationSettingsState createState() => _LocationSettingsState();
}

class _LocationSettingsState extends State<LocationSettings> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final ScrollController _horizontalScroll = ScrollController(keepScrollOffset: true);

  List<LocationModel>? _locations;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    getLocations();
    super.didChangeDependencies();
  }

  Future<void> getLocations() async {
    _locations = await getLocationsApi();
    setState(() {});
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
          onPressed: () async {
            bool? cv = await Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => AddLocationScreen()));
            if (cv == true) {
              getLocations();
            }
          },
          child:  Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18, color: getCardColor(context))),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.add,
                size: 30,
                color: getCardColor(context),
              )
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
                            'Locations',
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
                        onTap: () {},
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
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(
                            height: 0,
                          ),
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(
                              'View, filter and export your locations',
                              style: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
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
                                      hintText: 'Search by reference or client',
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
                                  showModalBottomSheet(
                                    context: context,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(16.0)),
                                    ),
                                    builder: (BuildContext context) {
                                      return MyFilterBottomSheet();
                                    },
                                  );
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
                          const Divider(
                            height: 1,
                            thickness: 1,
                            color: Colors.black54,
                          ),
                          ...?_locations?.map((e) {
                            return Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 15.0),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      SizedBox(
                                        width: 10,
                                      ),

                                      CircularAvatar(radius: 30,url: e.image,),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(e.name ?? "",
                                                style: TextStyle(
                                                    color: getTextColor(context),
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                            SizedBox(
                                              height: 5,
                                            ),
                                            Text(e.phoneNumber ?? "",
                                                style: TextStyle(
                                                    color: Colors.blueGrey,
                                                    fontSize: 12,
                                                    fontWeight:
                                                        FontWeight.w400)),
                                          ],
                                        ),
                                      ),
                                      e.isActive == "0"
                                          ? Container(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 5, horizontal: 8),
                                              decoration: BoxDecoration(
                                                  color: Colors.grey),
                                              child: Text(
                                                "Hidden",
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    color: getCardColor(context),
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            )
                                          : Container(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 5, horizontal: 8),
                                              decoration: BoxDecoration(
                                                  color: Colors.green),
                                              child: Text(
                                                "Active",
                                                style: TextStyle(
                                                    fontSize: 10,
                                                    color: getCardColor(context),
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          showDownloadSheet(
                                              delete: () async {
                                                await deleteLocationApi(
                                                    locationId: e.id!);
                                                getLocations();
                                              },
                                              location: e);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(10.0),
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
                                ),
                                const Divider(
                                  height: 1,
                                  thickness: 1,
                                  color: Colors.black54,
                                ),
                              ],
                            );
                          }),
                          const SizedBox(
                            height: 50,
                          ),
                          /*   Row(
                            children: [

                              Text("Showing 2 of 2",style: TextStyle(color: Colors.blueGrey.shade700,fontSize: 14,fontWeight: FontWeight.w400,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                              Spacer(),
                             // Text("View More",style: TextStyle(color: Colors.blueGrey.shade700,fontSize: 14,fontWeight: FontWeight.w400,),maxLines: 1,overflow: TextOverflow.ellipsis,),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(width: 30,),
                            ],
                          ),
                          SizedBox(height: 5,)*/
                        ],
                      ),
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

  void showDownloadSheet(
      {required Future Function() delete, required LocationModel location}) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: const Text(
                'Delete',
                style: TextStyle(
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
              child: const Text(
                'Edit',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                bool? cv = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) =>
                        AddLocationScreen(location: location)));
                if (cv == true) {
                  getLocations();
                }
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
