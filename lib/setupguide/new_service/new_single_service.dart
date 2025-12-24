import 'dart:convert';
import 'dart:core';
import 'dart:io';

import 'package:bookinzy/api/services/add_service.dart';
import 'package:bookinzy/api/services/categories/get_categories.dart';
import 'package:bookinzy/api/services/extra/add_service_extra.dart';
import 'package:bookinzy/api/services/staff/add_service_staff.dart';
import 'package:bookinzy/api/specialdays/add_special_days.dart';
import 'package:bookinzy/api/staff/get_staff_api.dart';
import 'package:bookinzy/api/timesheet/add_timesheet.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/service_staff_model.dart';
import 'package:bookinzy/models/specialday_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/setupguide/new_service/service_details.dart';
import 'package:bookinzy/setupguide/new_service/service_extra_tab.dart';
import 'package:bookinzy/setupguide/new_service/service_settings_tab.dart';
import 'package:bookinzy/setupguide/new_service/service_team.dart';
import 'package:bookinzy/setupguide/new_service/time_sheet_tab.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:bookinzy/setupguide/staffs/staff_schedule.dart';
import 'package:bookinzy/widgets/message_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NewSingleServiceScreen extends StatefulWidget {
  bool isNew;
  ServiceCategoryModel? cat;
  ServiceModel? service;

  NewSingleServiceScreen({super.key, this.isNew = false, this.cat, this.service});

  @override
  _NewSingleServiceScreenState createState() => _NewSingleServiceScreenState();
}

class _NewSingleServiceScreenState extends State<NewSingleServiceScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  List<ServiceCategoryModel> _categories = [];
  ServiceCategoryModel? _selectedCategory;

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _priceController = TextEditingController();

  bool _deposit = false;
  final TextEditingController _depositController = TextEditingController();
  String _depositType = "percent";

  Duration? _selectedDuration;
  Duration? _selectedTimeSlot;
  Duration _selectedBufferBefore = const Duration();
  Duration _selectedBufferAfter = const Duration();

  bool _hidePrice = false;
  bool _hideDuration = false;

  bool _isRecurring = false;
  String _repeatType = "Monthly";

  bool _fixedFullPeriod = false;
  final TextEditingController _fixedFullPeriodValueController =
      TextEditingController();
  String _fixedFullPeriodType = "Month";

  bool _fixedFrequency = false;
  final TextEditingController _fixedFrequencyValueController =
      TextEditingController();
  String? _fixedFrequencyType;

  String _paymentType = "The Customer pays separately for each appointment";

  String _selectedCapacity = "Alone";
  final TextEditingController _capacityController = TextEditingController();

  bool _bringPeople = false;

  final TextEditingController _descriptionController = TextEditingController();

  List<StaffModel>? _staffs;

  Future<void> getStaffs() async {
    _staffs = await getStaffApi();
    setState(() {});
  }

  List<ServiceStaffModel> _serviceStaffs = [];

  List<ServiceExtraModel> _serviceExtras = [];

  List<SpecialdayModel> specialDays = [];

  List<ScheduleDay> timesheetDays = List.generate(
      7,
      (index) => ScheduleDay(
          dayOff: 0,
          breaks: [],
          text: DateFormat('EEEE', 'en').format(DateTime(0, 0, index + 6))));

  bool specificTimesheet = false;

  File? imageFile;
  String selectedColor = colorToHexFlutter(Color(0xFF53D56C));

  @override
  void didChangeDependencies() {
    getStaffs();
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void initState() {
    getCategories();

    if(widget.service!=null){
      getServiceDetails();
    }

    super.initState();
  }

  void getServiceDetails(){

    ServiceModel service = widget.service!;
    _nameController.text = service.name??"";
    _priceController.text = service.price??"";
    _depositController.text = service.deposit??"";
    _depositType = service.depositType=="percent"?service.depositType!:"SAR";
    _deposit = service.deposit!=null?true:false;
    _selectedDuration = Duration(minutes: service.duration??0);
    _selectedTimeSlot = Duration(minutes: service.timeslotLength??0);
    _selectedBufferBefore = Duration(minutes: service.bufferBefore??0);
    _selectedBufferAfter = Duration(minutes: service.bufferAfter??0);
    _selectedBufferAfter = Duration(minutes: service.bufferAfter??0);
    _hidePrice = service.hidePrice==1?true:false;
    _hideDuration = service.hideDuration==1?true:false;
  }

  Future<void> getCategories() async {
    _categories = (await getCategoriesApi()) ?? [];
    setState(() {});

    if (widget.cat != null) {
      if (_categories.isNotEmpty) {
        _selectedCategory =
            _categories.where((element) => element.id == widget.cat!.id).first;
        setState(() {});
      }
    }
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: evenLightPurple,
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: SetupGuideWidget(context: context)),
            SizedBox(
              height: 8,
            ),
            Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                     widget.service!=null?"editService".tr():"addNewSingleService".tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: textDarkBlue),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(1.00, 0.00),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        child: Icon(
                          Icons.close,
                          color: black,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Divider(),
            SizedBox(
              height: 0,
            ),
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 5, right: 5, bottom: 0),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 0;
                              });
                            },
                            child: Container(
                              width: 100,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: _currentIndex == 0
                                      ? fullBlack
                                      : Colors.transparent,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  border: Border.all(
                                      color: _currentIndex == 0
                                          ? fullBlack
                                          : Colors.grey.shade400,
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 8),
                              child: Center(
                                child: Text(
                                  "serviceDetails".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: _currentIndex == 0
                                          ? Colors.white
                                          : fullBlack,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 1;
                              });
                            },
                            child: Container(
                              width: 60,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: _currentIndex == 1
                                      ? fullBlack
                                      : Colors.transparent,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  border: Border.all(
                                      color: _currentIndex == 1
                                          ? fullBlack
                                          : Colors.grey.shade400,
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 8),
                              child: Center(
                                child: Text(
                                  "team".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: _currentIndex == 1
                                          ? Colors.white
                                          : fullBlack,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 2;
                              });
                            },
                            child: Container(
                              width: 90,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: _currentIndex == 2
                                      ? fullBlack
                                      : Colors.transparent,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  border: Border.all(
                                      color: _currentIndex == 2
                                          ? fullBlack
                                          : Colors.grey.shade400,
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 8),
                              child: Center(
                                child: Text(
                                  "timeSheet".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: _currentIndex == 2
                                          ? Colors.white
                                          : fullBlack,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 3;
                              });
                            },
                            child: Container(
                              width: 60,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: _currentIndex == 3
                                      ? fullBlack
                                      : Colors.transparent,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  border: Border.all(
                                      color: _currentIndex == 3
                                          ? fullBlack
                                          : Colors.grey.shade400,
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 8),
                              child: Center(
                                child: Text(
                                  "extras".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: _currentIndex == 3
                                          ? Colors.white
                                          : fullBlack,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 2,
                          ),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentIndex = 4;
                              });
                            },
                            child: Container(
                              width: 70,
                              height: 40,
                              decoration: BoxDecoration(
                                  color: _currentIndex == 4
                                      ? fullBlack
                                      : Colors.transparent,
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  border: Border.all(
                                      color: _currentIndex == 4
                                          ? fullBlack
                                          : Colors.grey.shade400,
                                      width: 1,
                                      strokeAlign:
                                          BorderSide.strokeAlignInside)),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2, vertical: 8),
                              child: Center(
                                child: Text(
                                  "settings".tr(),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: _currentIndex == 4
                                          ? Colors.white
                                          : fullBlack,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Divider(),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: [
                        ServiceDetailsTab(
                          categories: _categories,
                          selectedCategory: _selectedCategory,
                          onChangedCategory: (ServiceCategoryModel? cat) {
                            setState(() {
                              _selectedCategory = cat;
                            });
                          },
                          nameController: _nameController,
                          priceController: _priceController,
                          depositController: _depositController,
                          depositType: _depositType,
                          deposit: _deposit,
                          onChangedDeposit: (val) {
                            setState(() {
                              _deposit = val;
                            });
                          },
                          onChangedDepositType: (val) {
                            setState(() {
                              _depositType = val!;
                            });
                          },
                          selectedDuration: _selectedDuration,
                          onChangedDuration: (Duration? value) {
                            setState(() {
                              _selectedDuration = value;
                            });
                          },
                          selectedTimeslot: _selectedTimeSlot,
                          onChangedTimeslot: (Duration? value) {
                            setState(() {
                              _selectedTimeSlot = value;
                            });
                          },
                          selectedBufferBefore: _selectedBufferBefore,
                          onChangedBufferBefore: (Duration? value) {
                            setState(() {
                              _selectedBufferBefore = value!;
                            });
                          },
                          selectedBufferAfter: _selectedBufferAfter,
                          onChangedBufferAfter: (Duration? value) {
                            setState(() {
                              _selectedBufferAfter = value!;
                            });
                          },
                          hidePrice: _hidePrice,
                          onChangedHidePrice: (val) {
                            setState(() {
                              _hidePrice = val;
                            });
                          },
                          hideDuration: _hideDuration,
                          onChangedHideDuration: (val) {
                            setState(() {
                              _hideDuration = val;
                            });
                          },
                          isRecurring: _isRecurring,
                          onChangedIsRecurring: (val) {
                            setState(() {
                              _isRecurring = val;
                            });
                          },
                          repeatType: _repeatType,
                          onChangedRepeatType: (val) {
                            setState(() {
                              _repeatType = val!;
                            });
                          },
                          fixedFullPeriod: _fixedFullPeriod,
                          onChangedFixedFullPeriod: (val) {
                            setState(() {
                              _fixedFullPeriod = val;
                            });
                          },
                          fixedFullPeriodValueController:
                              _fixedFullPeriodValueController,
                          fixedFullPeriodType: _fixedFullPeriodType,
                          onChangedFixedFullPeriodType: (val) {
                            setState(() {
                              _fixedFullPeriodType = val!;
                            });
                          },
                          fixedFrequency: _fixedFrequency,
                          onChangedFixedFrequency: (val) {
                            setState(() {
                              _fixedFrequency = val;
                            });
                          },
                          fixedFrequencyValueController:
                              _fixedFrequencyValueController,
                          paymentType: _paymentType,
                          onChangedPaymentType: (val) {
                            setState(() {
                              _paymentType = val!;
                            });
                          },
                          selectedCapacity: _selectedCapacity,
                          onChangedSelectedCapacity: (val) {
                            setState(() {
                              _selectedCapacity = val!;
                            });
                          },
                          capacityController: _capacityController,
                          bringPeople: _bringPeople,
                          onChangedBringPeople: (val) {
                            setState(() {
                              _bringPeople = val;
                            });
                          },
                          descriptionController: _descriptionController,
                          imageFile: imageFile,
                          updateImage: (File file) {
                            setState(() {
                              imageFile = file;
                            });
                          },
                          selectedColor: selectedColor,
                          updateColor: (color) {
                            setState(() {
                              selectedColor = color;
                            });
                          },
                        ),
                        ServiceTeamTab(
                          staffs: _staffs,
                          serviceStaffs: _serviceStaffs,
                          updateServiceStaffList: (List<ServiceStaffModel> ss) {
                            setState(() {
                              _serviceStaffs = ss;
                            });
                          },
                          getAllStaff: getStaffs,
                        ),
                        TimeSheetTab(
                            timesheetDays: timesheetDays,
                            specialDays: specialDays,
                            updateTimesheetDays: (List<ScheduleDay> ss) {
                              //setState(() {
                              timesheetDays = ss;
                              // });
                            },
                            updateSpecialdays: (List<SpecialdayModel> ss) {
                              // setState(() {
                              specialDays = ss;
                              //  });
                            },
                            updateSpecificTimesheet: (bool yn) {
                              setState(() {
                                specificTimesheet = yn;
                              });
                            },
                            specificTimesheet: specificTimesheet),
                        ServiceExtraTab(
                            context: context,
                            serviceExtras: _serviceExtras,
                            updateServiceExtrasList:
                                (List<ServiceExtraModel> ss) {
                              setState(() {
                                _serviceExtras = ss;
                              });
                            }),
                        ServiceSettingsTab()
                      ][_currentIndex],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: TextButton(
                        onPressed: () async {
                          Navigator.of(context).pop();

                        },
                        style: TextButton.styleFrom(
                          elevation: 5,
                        ),
                        child: Text('close'.tr(),
                            style:
                                TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ),
                  ),
                  if (!widget.isNew)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: TextButton(
                          onPressed: () async {},
                          style: TextButton.styleFrom(
                              elevation: 5, backgroundColor: Colors.green),
                          child: Text('hide'.tr(),
                              style:
                                  TextStyle(fontSize: 18, color: Colors.white)),
                        ),
                      ),
                    ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: TextButton(
                        onPressed: () async {
                          if (_nameController.text.isEmpty) {
                            showToast(context, "serviceNameRequired".tr());
                            return;
                          }
                          if (_selectedCategory == null) {
                            showToast(context, "serviceCategoryRequired".tr());
                            return;
                          }
                          if (_priceController.text.isEmpty) {
                            showToast(context, "servicePriceRequired".tr());
                            return;
                          }
                          if (_deposit) {
                            if (_depositController.text.isEmpty) {
                              showToast(context, "depositValueRequired".tr());
                              return;
                            }
                          }
                          if (_selectedDuration == null) {
                            showToast(context, "serviceDurationRequired".tr());
                            return;
                          }
                          if (_selectedTimeSlot == null) {
                            showToast(context, "timeslotLengthRequired".tr());
                            return;
                          }


                          if(specificTimesheet){

                            for (var element in timesheetDays) {
                              if (element.dayOff == 0) {
                                if (element.start == null) {
                                  Fluttertoast.showToast(
                                      msg: "pleaseEnterStartTime"
                                          .tr(args: [element.text]));
                                  _currentIndex = 2;
                                  return;
                                }
                                if (element.end == null) {
                                  Fluttertoast.showToast(
                                      msg: "pleaseEnterEndTime"
                                          .tr(args: [element.text]));

                                  _currentIndex = 2;
                                  return;
                                }
                                for (var element2 in element.breaks) {
                                  if (element2.from == null) {
                                    Fluttertoast.showToast(
                                        msg: "pleaseEnterBreakStart"
                                            .tr(args: [element.text]));

                                    _currentIndex = 2;
                                    return;
                                  }
                                  if (element2.to == null) {
                                    Fluttertoast.showToast(
                                        msg: "pleaseEnterBreakEnd"
                                            .tr(args: [element.text]));

                                    _currentIndex = 2;
                                    return;
                                  }
                                }
                              }
                            }
                          }


                          /*    if (_selectedBufferBefore == null) {
                            showToast(context, "Buffertime Before is Required");
                            return;
                          }
                          if (_selectedBufferAfter == null) {
                            showToast(context, "Buffertime After is Required");
                            return;
                          }*/
                          if (_isRecurring) {
                            if (_fixedFullPeriod) {
                              if (_fixedFullPeriodValueController
                                  .text.isEmpty) {
                                showToast(
                                    context, "fixedFullPeriodRequired".tr());
                                return;
                              }
                            }
                            if (_fixedFrequency) {
                              if (_fixedFrequencyValueController.text.isEmpty) {
                                showToast(
                                    context, "fixedFrequencyRequired".tr());
                                return;
                              }
                            }
                          }
                          if (_selectedCapacity == "Group") {
                            if (_capacityController.text.isEmpty) {
                              showToast(context, "maxCapacityRequired".tr());
                              return;
                            }
                          }

                          if (_serviceStaffs.isEmpty) {
                            showToast(context, "addTeamMembers".tr());
                            _currentIndex = 1;
                            setState(() {});
                            return;
                          } else {
                            for (var element in _serviceStaffs) {
                              if (element.depositType == "SAR") {
                                if ((int.parse(element.price ?? "0")) <
                                    (int.parse(element.deposit ?? "0"))) {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (context) {
                                      return DefaultMessageSheet(
                                          message:
                                              "staffDepositExceedsPrice".tr());
                                    },
                                  );
                                  _currentIndex = 1;
                                  setState(() {});
                                  return;
                                }
                              }
                              if (element.depositType == "percent") {
                                if (int.parse(element.deposit ?? "0") > 100) {
                                  showModalBottomSheet(
                                    context: context,
                                    builder: (context) {
                                      return DefaultMessageSheet(
                                          message:
                                              "staffDepositExceedsPrice".tr());
                                    },
                                  );
                                  _currentIndex = 1;
                                  setState(() {});
                                  return;
                                }
                              }
                            }
                          }

                          Map<String, String> data = {
                            "name": _nameController.text,
                            "category_id": _selectedCategory!.id.toString(),
                            "price": _priceController.text,
                            "deposit": _depositController.text,
                            "deposit_type": _depositType,
                            "duration": _selectedDuration!.inMinutes.toString(),
                            "timeslot_length":
                                _selectedTimeSlot!.inMinutes.toString(),
                            "buﬀer_before":
                                _selectedBufferBefore.inMinutes.toString(),
                            "buﬀer_after":
                                _selectedBufferAfter.inMinutes.toString(),
                            "hide_price": _hidePrice ? "1" : "0",
                            "hide_duration": _hideDuration ? "1" : "0",
                            "is_recurring": _isRecurring ? "1" : "0",
                            "full_period_value":
                                _fixedFullPeriodValueController.text,
                            "repeat_frequency":
                                _fixedFrequencyValueController.text,
                            "max_capacity": _selectedCapacity == "Alone"
                                ? "1"
                                : _capacityController.text,
                            "notes": _descriptionController.text,
                            "is_active": "1",
                            "is_visible": "1",
                            "color": selectedColor,
                          };
                          if (_isRecurring) {
                            data.addAll({
                              "full_period_type":
                                  _fixedFullPeriodType.toLowerCase(),
                              "repeat_type": _repeatType.toLowerCase(),
                              "recurring_payment_type": _paymentType,
                              "is_ﬁx_time": _fixedFullPeriod ? "1" : "0",
                            });
                          }

                          String? id = await addServiceApi(
                              serviceMap: data, imageFile: imageFile);

                          if (id != null) {
                            if (_serviceStaffs.isEmpty) {
                              showToast(context, "Please add Team Members");
                            } else {
                              print(_serviceStaffs.first.toJson().toString());

                              for (var element in _serviceStaffs) {
                                await addServiceStaffApi(serviceStaffMap: {
                                  "price": element.price ?? "",
                                  "deposit": element.deposit ?? "",
                                  "deposit_type": element.depositType,
                                  "staff_id": element.staffId?.toString() ?? "",
                                  "service_id": id
                                });
                              }
                            }

                            if (specificTimesheet) {
                              bool check = true;
                              for (var element in timesheetDays) {
                                if (element.dayOff == 0) {
                                  if (element.start == null) {
                                    Fluttertoast.showToast(
                                        msg: "pleaseEnterStartTime"
                                            .tr(args: [element.text]));
                                    check = false;
                                    return;
                                  }
                                  if (element.end == null) {
                                    Fluttertoast.showToast(
                                        msg: "pleaseEnterEndTime"
                                            .tr(args: [element.text]));
                                    check = false;
                                    return;
                                  }
                                  for (var element2 in element.breaks) {
                                    if (element2.from == null) {
                                      Fluttertoast.showToast(
                                          msg: "pleaseEnterBreakStart"
                                              .tr(args: [element.text]));
                                      check = false;
                                      return;
                                    }
                                    if (element2.to == null) {
                                      Fluttertoast.showToast(
                                          msg: "pleaseEnterBreakEnd"
                                              .tr(args: [element.text]));
                                      check = false;
                                      return;
                                    }
                                  }
                                }
                              }
                              if (check) {
                                bool? ch = await addTimesheet(
                                    id,
                                    null,
                                    jsonEncode(timesheetDays.map((e) {
                                      return e.toApiJson();
                                    }).toList()));

                                /*   if (ch == null) {
                                Fluttertoast.showToast(msg: "Error");
                                return;
                              }
                              if (ch == false) {
                                Fluttertoast.showToast(msg: "Error");
                                return;
                              }
                              if (ch == true) {
                                Fluttertoast.showToast(
                                    msg: "Timesheet Added Success");
                                // Navigator.of(context).pop(true);


                              }
    */
                              }
                            }

                            showToast(context, "serviceAddedSuccess".tr());
                          } else {
                            showToast(context, "serverError".tr());
                          }

                          if (specialDays.isNotEmpty) {
                            bool check = true;
                            for (var element in specialDays) {
                              if (element.date == null) {
                                Fluttertoast.showToast(msg: "pleaseEnterDate");
                                check = false;
                                return;
                              }

                              if (element.start == null) {
                                Fluttertoast.showToast(
                                    msg: "pleaseEnterStartTimeForDay".tr());
                                check = false;
                                return;
                              }
                              if (element.end == null) {
                                Fluttertoast.showToast(
                                    msg: "pleaseEnterEndTimeForDay".tr());
                                check = false;
                                return;
                              }

                              for (var element2 in element.breaks ?? []) {
                                if (element2.from == null) {
                                  Fluttertoast.showToast(
                                      msg: "pleaseEnterBreakStart2".tr());
                                  check = false;
                                  return;
                                }
                                if (element2.to == null) {
                                  Fluttertoast.showToast(
                                      msg: "pleaseEnterBreakEnd2".tr());
                                  check = false;
                                  return;
                                }
                              }
                            }
                            if (check == true) {
                              for (var element in specialDays) {
                                await addSpecialDay(id, null,
                                    jsonEncode(element), element.date!);
                              }
                            }
                          }

                          if(id!=null){
                            if(_serviceExtras.isNotEmpty){
                              for (var element in _serviceExtras) {
                                await addServiceExtraApi(serviceExtraMap: {
                                  'service_id': id,
                                  'name': element.name.toString(),
                                  'hide_price': element.hidePrice.toString(),
                                  'price': element.price.toString(),
                                  'duration': element.duration.toString(),
                                  'hide_duration': element.hideDuration.toString(),
                                  'min_quantity': element.minQuantity.toString(),
                                  'max_quantity': element.maxQuantity.toString(),
                                  'notes': element.notes??"",
                                  'is_active': element.isActive.toString()
                                });

                              }
                            }

                          }

                          Navigator.of(context).pop(true);
                        },
                        style: TextButton.styleFrom(
                            elevation: 5, backgroundColor: primaryColor),
                        child: Text('save'.tr(),
                            style:
                                TextStyle(fontSize: 18, color: Colors.white)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}
