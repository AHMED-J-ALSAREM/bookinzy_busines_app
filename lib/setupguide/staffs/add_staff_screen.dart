import 'dart:convert';
import 'dart:io';

import 'package:bookinzy/api/holidays/add_holidays.dart';
import 'package:bookinzy/api/holidays/delete_holidays_api.dart';
import 'package:bookinzy/api/holidays/get_holidays_api.dart';
import 'package:bookinzy/api/location/getlocations.dart';
import 'package:bookinzy/api/services/get_services.dart';
import 'package:bookinzy/api/services/staff/add_service_staff.dart';
import 'package:bookinzy/api/staff/add_staff_api.dart';
import 'package:bookinzy/api/staff/update_staff_api.dart';
import 'package:bookinzy/api/timesheet/add_timesheet.dart';
import 'package:bookinzy/api/timesheet/delete_timesheet_api.dart';
import 'package:bookinzy/api/timesheet/get_timesheet.dart';
import 'package:bookinzy/api/timesheet/update_timesheet_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/holidays_model.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/models/service_staff_model.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/models/timesheet_model.dart';
import 'package:bookinzy/providers/staff_provider.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:bookinzy/setupguide/staffs/staff_holidays_tab.dart';
import 'package:bookinzy/setupguide/staffs/staff_select_service.dart';
import 'package:bookinzy/setupguide/staffs/staff_timesheet_tab.dart';
import 'package:bookinzy/widgets/circle_image_button.dart';
import 'package:bookinzy/widgets/close_button.dart';
import 'package:bookinzy/widgets/country_code_picker.dart';
import 'package:bookinzy/widgets/phone_number_field.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:provider/provider.dart';

class AddStaffScreen extends StatefulWidget {
  final StaffModel? staffModel;
  final bool isFromService;

  const AddStaffScreen({super.key, this.staffModel, this.isFromService = false});

  @override
  _AddStaffScreenState createState() => _AddStaffScreenState();
}

class _AddStaffScreenState extends State<AddStaffScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _professionController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _allowLogin = false;

  int? timesheetId;

  final ImagePicker _picker = ImagePicker();
  File? _imageFile;
  String selectedCode = "+966";

  List<LocationModel> _locations = [];
  List<ServiceModel> _services = [];

  List<LocationModel> _selectedLocations = [];
  List<ServiceStaffModel> _selectedServicesStaff = [];

  int _currentIndex = 0;

  List<DateTime>? dateTimesOld;

  List<HolidayModel>? holidayModels;

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getLocations() async {
    _locations = (await getLocationsApi()) ?? [];
    setState(() {});
  }

  Future<void> getServices() async {
    _services = (await getServiceApi()) ?? [];
    setState(() {});
  }

  Future<void> getData() async {
    StaffProvider p = Provider.of<StaffProvider>(context, listen: false);

    p.resetProvider();

    await getLocations();
    await getServices();

    if (widget.staffModel != null) {
      StaffModel dd = widget.staffModel!;

      if (dd.phoneNumber != null) {
        if (dd.phoneNumber!.isNotEmpty) {
          print(dd.phoneNumber!);
          try {
            final frPhone0 = PhoneNumber.parse(dd.phoneNumber!);

            if (frPhone0.countryCode.isNotEmpty) {
              selectedCode = "+${frPhone0.countryCode}";
            }
            _phoneController.text = frPhone0.nsn;
          } catch (e) {
            _phoneController.text = dd.phoneNumber!;
          }
        }
      }

      if (widget.staffModel!.locations != null) {
        _selectedLocations = _locations
            .where((element) =>
                widget.staffModel!.locations!.contains(element.id!))
            .toList();
      }
      if (widget.staffModel!.services.isNotEmpty) {
        _selectedServicesStaff = widget.staffModel!.services.map((e) {
          ServiceStaffModel ss = ServiceStaffModel();
          ss.id = e.serviceId;
          ss.serviceId = e.serviceId;
          if (double.parse(e.price) < 0) {
            ss.price = null;
          } else {
            ss.price = e.price;
            ss.priceController = TextEditingController(text: e.price);
          }
          if (double.parse(e.deposit) < 0) {
            ss.deposit = null;
          } else {
            ss.deposit = e.deposit;
            ss.depositController = TextEditingController(text: e.deposit);
          }

          ss.depositType = e.depositType;

          return ss;
        }).toList();
      }

      _fullNameController.text = dd.name ?? "";
      _emailController.text = dd.email ?? "";
      _professionController.text = dd.profession ?? "";
      _notesController.text = dd.about ?? "";

      if (dd.userId != null) {
        _allowLogin = true;
      }

      setState(() {});

      List<TimesheetModel>? timesheets = await getTimesheet();
      if (timesheets != null) {
        print("called98");
        List<TimesheetModel> myTimesheets = timesheets
            .where((element) => element.staffId == widget.staffModel?.id)
            .toList();
        if (myTimesheets.isNotEmpty) {
          TimesheetModel timesheet = myTimesheets.first;

          timesheetId = timesheet.id;

          p.days = timesheet.days.asMap().map((int key, ScheduleDay value) {
            ScheduleDay day = value;
            day.text = DateFormat('EEEE','en').format(DateTime(0, 0, key + 6));
            return MapEntry(key, day);
          }).values.toList();
          p.setSpecificTimesheet = true;

          print("called99");
          setState(() {});
        }
      }

      List<HolidayModel>? holidays =
          await getHolidaysApi(widget.staffModel!.id!);

      if (holidays != null) {
        holidayModels = holidays;

        List<DateTime> dateTimes = holidays.map((e) => e.date).toList();

        p.dates = dateTimes;
        dateTimesOld = dateTimes;
      }
    }
  }

  final List<TabItem> _tabs = [
    TabItem(
        label: "staffDetails".tr(),
        borderRadius: BorderRadius.circular(20),
        width: 0),
    TabItem(
        label: "timeSheet".tr(),
        borderRadius: BorderRadius.circular(20),
        width: 0),
    TabItem(
        label: "holidays".tr(),
        borderRadius: BorderRadius.circular(20),
        width: 0),
  ];

  @override
  Widget build(BuildContext context) {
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
            Row(
              children: [
                SizedBox(
                  width: 15,
                ),
                Expanded(
                  child: Text(
                    widget.staffModel != null
                        ? "editTeamMember".tr()
                        : 'addTeamMember'.tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: textDarkBlue),
                  ),
                ),
                ClossGoButton(context: context),
              ],
            ),
            Divider(),
            Row(
              children: _tabs.asMap().entries.map((entry) {
                final index = entry.key;
                final tab = entry.value;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _currentIndex = index;
                        });
                      },
                      child: Container(
                        //width: tab.width,
                        height: 40,
                        decoration: BoxDecoration(
                          color: _currentIndex == index
                              ? fullBlack
                              : Colors.transparent,
                          borderRadius: tab.borderRadius,
                          border: Border.all(
                            color: _currentIndex == index
                                ? fullBlack
                                : Colors.grey.shade400,
                            width: 1,
                          ),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                        child: Center(
                          child: Text(
                            tab.label,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _currentIndex == index
                                  ? Colors.white
                                  : fullBlack,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            Divider(),
            SizedBox(
              height: 10,
            ),
            _buildTabContent(_currentIndex),
            SizedBox(
              height: 10,
            ),
            Divider(),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  saveOrCreateStaff();
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child: Text(
                    widget.staffModel != null ? "save".tr() : 'create'.tr(),
                    style: TextStyle(fontSize: 18, color: Colors.white)),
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

  Widget _buildTabContent(int index) {
    final tabWidgets = [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "basicInfo".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: CircleImageWithButton(
                    imageUrl: widget.staffModel?.profileImage,
                    imageFile: _imageFile,
                    onTap: () async {
                      // pickImage();
                      XFile? pickedImage =
                          await _picker.pickImage(source: ImageSource.gallery);
                      if (pickedImage != null) {
                        setState(() {
                          _imageFile = File(pickedImage.path);
                        });
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "fullName".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 50,
                  child: NormalTextField(
                    controller: _fullNameController,
                    hintText: "fullNameHint".tr(),
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "profession".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 50,
                  child: NormalTextField(
                    controller: _professionController,
                    hintText: "professionHint".tr(),
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "emailLabel".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: 50,
                  child: NormalTextField(
                    controller: _emailController,
                    hintText: "emailHint".tr(),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Switch(
                        value: _allowLogin,
                        onChanged: (val) {
                          if (widget.staffModel?.userId == null) {
                            setState(() {
                              _allowLogin = val;
                            });
                          } else {
                            if (val == true) {
                              setState(() {
                                _allowLogin = val;
                              });
                            }
                          }
                        }),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'allowToLogin'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textDarkBlue),
                      textAlign: TextAlign.start,
                    )
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                if (_allowLogin)
                  Column(
                    children: [
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "password".tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textDarkBlue),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: NormalTextField(
                          controller: _passwordController,
                          hintText: widget.staffModel?.userId == null
                              ? "passwordHint".tr()
                              : "unchanged".tr(),
                          enabled:
                              widget.staffModel?.userId == null ? true : false,
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                    ],
                  ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "phone".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                NormalPhoneField(
                  selectedCode: selectedCode,
                  controller: _phoneController,
                  onTap: () async {
                    final picked = await selectCountryCode(context);
                    // Null check
                    if (picked != null) {
                      setState(() {
                        selectedCode = picked.dialCode;
                      });
                    }
                  },
                ),
                SizedBox(
                  height: 25,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    'locations'.tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Wrap(
                  children: _selectedLocations
                      .map((e) => Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5)),
                            ),
                            padding: EdgeInsets.all(4),
                            margin: EdgeInsets.all(2),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  e.name ?? "No Name",
                                  style: TextStyle(color: Colors.grey.shade800),
                                ),
                                SizedBox(
                                  width: 2,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    _selectedLocations.remove(e);
                                    setState(() {});
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: Colors.grey.shade800,
                                  ),
                                )
                              ],
                            ),
                          ))
                      .toList(),
                ),
                SizedBox(
                  height: 5,
                ),
                Container(
                  height: 50,
                  padding: EdgeInsets.only(left: 10, bottom: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color: primaryColor,
                        width: 0.6,
                      ),
                      color: Colors.white),
                  child: DropdownButton<LocationModel>(
                    items: _locations
                        .where(
                            (element) => !_selectedLocations.contains(element))
                        .map(
                          (e) => DropdownMenuItem(
                            value: e,
                            child: Text(e.name ?? "noName".tr()),
                          ),
                        )
                        .toList(),
                    isExpanded: true,
                    value: null,
                    hint: Text("select".tr()),
                    underline: SizedBox.shrink(),
                    padding: EdgeInsets.only(top: 5),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                    onChanged: (LocationModel? value) {
                      _selectedLocations.add(value!);
                      setState(() {});
                    },
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    'services'.tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Wrap(
                  children: _services
                      .where((element) => _selectedServicesStaff
                          .map((e) => e.serviceId)
                          .contains(element.id))
                      .map((e) => Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5)),
                            ),
                            padding: EdgeInsets.all(4),
                            margin: EdgeInsets.all(2),
                            child: Text(
                              e.name ?? "noName".tr(), overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                              style: TextStyle(color: Colors.grey.shade800),
                            ),
                          ))
                      .toList(),
                ),
                SizedBox(
                  height: 5,
                ),
                GestureDetector(
                  onTap: () async {
                    List<ServiceStaffModel>? serviceStaffs1 =
                        await Navigator.of(context).push(CupertinoPageRoute(
                            builder: (context) => StaffSelectService(
                                  services: _services,
                                  serviceStaffs: _selectedServicesStaff,
                                )));

                    if (serviceStaffs1 != null) {
                      _selectedServicesStaff = serviceStaffs1;
                      setState(() {});
                    }
                  },
                  child: Container(
                    height: 50,
                    padding: EdgeInsets.only(left: 10, bottom: 5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(6)),
                        border: Border.all(
                          color: primaryColor,
                          width: 0.6,
                        ),
                        color: Colors.white),
                    child: DropdownButton<ServiceModel>(
                      items: [],
                      hint: Text("selectServices".tr()),
                      isExpanded: true,
                      value: null,
                      underline: SizedBox.shrink(),
                      padding: EdgeInsets.only(top: 5),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: textDarkBlue),
                      onChanged: null,
                    ),
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "note".tr(),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  child: NormalTextField(
                    controller: _notesController,
                    maxLines: 5,
                    hintText: '',
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
              ],
            ),
          ),
        ),
      ),
      Expanded(child: StaffTimesheetTab()),
      Expanded(child: StaffHolidaysTab())
    ];

    return tabWidgets[index];
  }

  Future<void> saveOrCreateStaff() async {
    StaffProvider p = Provider.of<StaffProvider>(context, listen: false);

    if (_fullNameController.text.isEmpty) {
      Fluttertoast.showToast(msg: "staffNameRequired".tr());
      return;
    }
    if (_professionController.text.isEmpty) {
      Fluttertoast.showToast(msg: "professionRequired".tr());
      return;
    }
    if (_emailController.text.isEmpty) {
      Fluttertoast.showToast(msg: "emailRequired".tr());
      return;
    }
    if (_allowLogin) {
      if (widget.staffModel?.userId == null) {
        if (_passwordController.text.isEmpty) {
          Fluttertoast.showToast(msg: "passwordRequired".tr());
          return;
        }
      }
    }
/*
    if (_phoneController.text.isEmpty) {
      Fluttertoast.showToast(msg: "phoneRequired".tr());
      return;
    }*/

    List<ScheduleDay> days = p.days;

    bool check = true;
    if (p.specificTimesheet == false) {
      /* Fluttertoast.showToast(
                        msg: "Timesheet Added Success");*/
/*
      Navigator.of(context)
          .pushReplacement(CupertinoPageRoute(
          builder: (context) => SpecialDaysScreen(
            staffId: widget.staffId,
          )));*/
    } else {
      print(days.map((e) => e.toJson()).toList().toString());

      for (var element in days) {
        if (element.dayOff == 0) {
          if (element.start == null) {
            Fluttertoast.showToast(
                msg: "pleaseEnterStartTime".tr(args: [element.text]));
            print(element.text);
            check = false;
            return;
          }
          if (element.end == null) {
            Fluttertoast.showToast(
                msg: "pleaseEnterEndTime".tr(args: [element.text]));
            check = false;
            return;
          }
          for (var element2 in element.breaks) {
            if (element2.from == null) {
              Fluttertoast.showToast(
                  msg: "pleaseEnterBreakStart".tr(args: [element.text]));
              check = false;
              return;
            }
            if (element2.to == null) {
              Fluttertoast.showToast(
                  msg: "pleaseEnterBreakEnd".tr(args: [element.text]));
              check = false;
              return;
            }
          }
        }
      }
    }

    /* if (p.dates.isEmpty) {
      Fluttertoast.showToast(
          msg: "pleaseSelectADate".tr(),
          backgroundColor: Colors.red);
      return;
    }*/

    if (widget.staffModel == null) {
      Map<String, String> data = {
        'name': _fullNameController.text,
        'profession': _professionController.text,
        'email': _emailController.text,
        'locations': _selectedLocations.map((e) => e.id).toList().toString(),
        'about': _notesController.text,
        'is_active': 1.toString(),
      };
      if (_phoneController.text.isNotEmpty) {
        data.addAll({
          'phone_number': selectedCode +
              _phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''),
        });
      }
      if (widget.staffModel?.userId == null) {
        if (_allowLogin) {
          data.addAll({"password": _passwordController.text});
        }
      }

      String? staffId = await addStaffApi(data, _imageFile);
      if (staffId != null) {
        for (var element in _selectedServicesStaff) {
          addServiceStaffApi(serviceStaffMap: {
            "price": element.price ?? "",
            "deposit": element.price ?? "",
            "deposit_type": element.depositType,
            "staff_id": staffId,
            "service_id": element.serviceId?.toString() ?? ""
          });
        }

        if (p.specificTimesheet) {
          if (check) {
            await saveOrCreateStaffTimesheet(staffId);
          }
        }
        if (p.dates.isNotEmpty) {
          await saveOrCreateStaffHolidays(staffId);
        }
        Fluttertoast.showToast(msg: "staffAddedSuccess".tr());
        Navigator.pop(context, true);
        if (widget.isFromService) {
          // Navigator.pop(context, true);
        } else {
          // Navigator.of(context).pop();
          //    Navigator.of(context)
          //        .pushReplacement(CupertinoPageRoute(
          //        builder: (context) => TeamMemberSchedule(
          //          staffId: staffId,
          //        )));
        }
      } else {
        Fluttertoast.showToast(msg: "error".tr());
      }
    } else {
      Map<String, String> data = {
        'name': _fullNameController.text,
        'profession': _professionController.text,
        'email': _emailController.text,
        'locations': _selectedLocations.map((e) => e.id).toList().toString(),
        'about': _notesController.text,
        'is_active': 1.toString(),
      };

      if (_phoneController.text.isNotEmpty) {
        data.addAll({
          'phone_number': selectedCode +
              _phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''),
        });
      }
      if (_allowLogin) {
        data.addAll({"password": _passwordController.text});
      }
      bool? staffId = await updateStaffApi(
          data, _imageFile, widget.staffModel?.id.toString() ?? "");
      await saveOrCreateStaffTimesheet(widget.staffModel?.id.toString() ?? "");
      await saveOrCreateStaffHolidays(widget.staffModel?.id.toString() ?? "");
      if (staffId ?? false) {
        Fluttertoast.showToast(msg: "staffUpdatedSuccess".tr());
        Navigator.of(context).pop(true);
      } else {
        Fluttertoast.showToast(msg: "error".tr());
      }
    }
  }

  Future<void> saveOrCreateStaffTimesheet(String staffId) async {
    StaffProvider p = Provider.of<StaffProvider>(context, listen: false);

    List<ScheduleDay> days = p.days;

    if (widget.staffModel == null) {
      if (true) {
        bool? ch = await addTimesheet(
            null,
            staffId,
            jsonEncode(days.map((e) {
              return e.toApiJson();
            }).toList()));
        if (ch == null) {
          Fluttertoast.showToast(msg: "error".tr());
          return;
        }
        if (ch == false) {
          Fluttertoast.showToast(msg: "error".tr());
          return;
        }
        if (ch == true) {
          //   Fluttertoast.showToast(
          //       msg: "timesheetAddedSuccess".tr());
          // Navigator.of(context).pop(true);

          //  Navigator.of(context).pushReplacement(CupertinoPageRoute(
          //     builder: (context) => SpecialDaysScreen(staffId:widget.staffId)));
        }
      }
    } else {
      if (timesheetId != null) {
        if (p.specificTimesheet) {
          bool? ch = await updateTimesheetApi(
              timesheetId,
              jsonEncode(days.map((e) {
                return e.toApiJson();
              }).toList()));
          if (ch == null) {
            Fluttertoast.showToast(msg: "error".tr());
            return;
          }
          if (ch == false) {
            Fluttertoast.showToast(msg: "error".tr());
            return;
          }
          if (ch == true) {
            //   Fluttertoast.showToast(
            //       msg: "timesheetAddedSuccess".tr());
            // Navigator.of(context).pop(true);

            //  Navigator.of(context).pushReplacement(CupertinoPageRoute(
            //     builder: (context) => SpecialDaysScreen(staffId:widget.staffId)));
          }
        } else {
          deleteTimesheetApi(id: timesheetId!);
        }
      } else {
        if (p.specificTimesheet) {
          if (true) {
            bool? ch = await addTimesheet(
                null,
                staffId,
                jsonEncode(days.map((e) {
                  return e.toApiJson();
                }).toList()));
            if (ch == null) {
              Fluttertoast.showToast(msg: "error".tr());
              return;
            }
            if (ch == false) {
              Fluttertoast.showToast(msg: "error".tr());
              return;
            }
            if (ch == true) {
              //   Fluttertoast.showToast(
              //       msg: "timesheetAddedSuccess".tr());
              // Navigator.of(context).pop(true);

              //  Navigator.of(context).pushReplacement(CupertinoPageRoute(
              //     builder: (context) => SpecialDaysScreen(staffId:widget.staffId)));
            }
          }
        }
      }
    }
  }

  Future<void> saveOrCreateStaffHolidays(String staffId) async {
    StaffProvider p = Provider.of<StaffProvider>(context, listen: false);

    if (widget.staffModel == null) {
      for (var element in p.dates) {
        await addHolidays(null, staffId, element.toString().substring(0, 11));
      }
    } else {
      if (dateTimesOld != null) {
        List<String> det =
            p.dates.map((e) => DateFormat("yyyy-MM-dd",'en').format(e!)).toList();

        for (var element in dateTimesOld!) {
          String date = DateFormat("yyyy-MM-dd",'en').format(element);
          if (!det.contains(date)) {
            deleteHolidaysApi(
                id: holidayModels!
                    .where((element) =>
                        DateFormat("yyyy-MM-dd",'en').format(element.date) == date)
                    .first
                    .id);
          }
        }
        for (var element in p.dates) {
          if (dateTimesOld!.any((e) => isSameDate(e, element!))) {
          } else {
            await addHolidays(
                null, staffId, element.toString().substring(0, 11));
          }
        }
      } else {
        for (var element in p.dates) {
          await addHolidays(null, staffId, element.toString().substring(0, 11));
        }
      }
    }
  }
}

class TabItem {
  final String label;
  final double width;
  final BorderRadius? borderRadius;

  TabItem({
    required this.label,
    required this.width,
    this.borderRadius,
  });
}
