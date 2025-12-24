import 'package:bookinzy/api/staff/delete_staff_api.dart';
import 'package:bookinzy/api/staff/get_staff_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/staff_model.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:bookinzy/setupguide/staffs/add_staff_screen.dart';
import 'package:bookinzy/widgets/back_button.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class StaffManageScreen extends StatefulWidget {
  const StaffManageScreen({super.key});

  @override
  _StaffManageScreenState createState() => _StaffManageScreenState();
}

class _StaffManageScreenState extends State<StaffManageScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  List<StaffModel>? _staffs;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    getStaffs();
    super.didChangeDependencies();
  }

  Future<void> getStaffs() async {
    _staffs = await getStaffApi();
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
      backgroundColor: evenLightPurple,
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () async {
            bool? cv = await Navigator.of(context).push(
                CupertinoPageRoute(builder: (context) => AddStaffScreen()));
            //if(cv==true){
            getStaffs();
            // }

          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18, color: Colors.white)),
              SizedBox(
                width: 5,
              ),
              Icon(
                Icons.add,
                size: 30,
                color: Colors.white,
              )
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
                onTap: () {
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
                  child: BackGoButton(context: context,),
                ),

                Align(
                  alignment: AlignmentDirectional(1.00, 0.00),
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
            Divider(),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          'teamMembers'.tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: textDarkBlue),
                        ),
                      ),
                      SizedBox(
                        height: 30,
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
                                  hintText: 'searchByNameOrTitle'.tr(),
                                  hintStyle: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: Colors.grey),
                                  prefixIcon: Icon(
                                    Icons.search,
                                    color: Colors.black,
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
                                  fillColor: Colors.white,
                                ),
                                style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: darkGrey,
                                  width: 0.6,
                                  strokeAlign: BorderSide.strokeAlignInside,
                                  style: BorderStyle.solid),
                              borderRadius: BorderRadius.circular(6),
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Icon(Icons.filter_list_rounded),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      ...?_staffs?.map((e) {
                            print(e.profileImage);
                        return GestureDetector(
                          onTap: () async {
                            bool? cv = await Navigator.of(context).push(CupertinoPageRoute(
                                builder: (context) => AddStaffScreen(
                                  staffModel: e,
                                )));
                            if (cv == true) {
                              getStaffs();
                            }
                          },
                          child: Column(
                            children: [
                              SizedBox(
                                height: 10,
                              ),
                              Row(
                                children: [

                                  CircularAvatar(radius: 30,url: e.profileImage,),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        Text(
                                          e.name ?? "",
                                          style: TextStyle(fontFamily: "ReadexPro",
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: textDarkBlue),
                                          textAlign: TextAlign.start,
                                        ),
                                        Text(
                                          e.email ?? "",
                                          style: TextStyle(fontFamily: "ReadexPro",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  textDarkBlue.withOpacity(0.7)),
                                          textAlign: TextAlign.start,
                                        ),
                                        Text(
                                          e.phoneNumber ?? "",
                                          style: TextStyle(fontFamily: "ReadexPro",
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color:
                                                  textDarkBlue.withOpacity(0.7)),
                                          textAlign: TextAlign.start,
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      showStaffOptionsSheet(
                                          delete: () async {
                                            await deleteStaffApi(staffId: e.id!);
                                            getStaffs();
                                          },
                                          staff: e);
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
                              SizedBox(
                                height: 10,
                              ),
                              Divider(),
                            ],
                          ),
                        );
                      }),
                      SizedBox(
                        height: 50,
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
      ),
    );
  }

  void showStaffOptionsSheet(
      {required Future Function() delete, required StaffModel staff}) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child:  Text(
                'delete'.tr(),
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
              child:  Text(
                'edit'.tr(),
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                bool? cv = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => AddStaffScreen(
                          staffModel: staff,
                        )));
                if (cv == true) {
                  getStaffs();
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
              'close'.tr(),
              style: TextStyle(
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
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
                'downloadPdf'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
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
                'downloadExcel'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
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
                'downloadCsv'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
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
                'createShareLink'.tr(),
                style: TextStyle(
                    color: textDarkBlue,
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
                  color: textDarkBlue,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
            ),
          ),
        );
      },
    );
  }
}
