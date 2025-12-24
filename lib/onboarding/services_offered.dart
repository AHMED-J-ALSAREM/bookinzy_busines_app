import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/onboarding/onboarding_check.dart';
import 'package:bookinzy/widgets/logout_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ServicesOfferScreen extends StatefulWidget {
  OnBoardingRequestModel data;

  ServicesOfferScreen({super.key, required this.data});

  @override
  _ServicesOfferScreenState createState() => _ServicesOfferScreenState();
}

class _ServicesOfferScreenState extends State<ServicesOfferScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController _serviceTypeController = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  final List<ServiceTypeModel> _serviceList = [
    ServiceTypeModel(
        asset: "assets/images/services/presentation.png",
        title: 'trainingServices'.tr(),
        subtitle: 'trainingServicesSubtitle'.tr(),
        selected: true),
    ServiceTypeModel(
        asset: "assets/images/services/healthcare.png",
        title: 'healthServices'.tr(),
        subtitle: 'healthServicesSubtitle'.tr(),
        selected: false),
    ServiceTypeModel(
        asset: "assets/images/services/beauty.png",
        title: 'beautyServices'.tr(),
        subtitle: 'beautyServicesSubtitle'.tr(),
        selected: false),
    ServiceTypeModel(
        asset: "assets/images/services/sport.png",
        title: 'sportsServices'.tr(),
        subtitle: 'sportsServicesSubtitle'.tr(),
        selected: false),
    ServiceTypeModel(
        asset: "assets/images/services/equipment.png",
        title: 'rentServices'.tr(),
        subtitle: 'rentServicesSubtitle'.tr(),
        selected: false),
    ServiceTypeModel(
        asset: "assets/images/services/application.png",
        title: 'otherServices'.tr(),
        subtitle: 'otherServicesSubtitle'.tr(),
        selected: false)
  ];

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
    return Scaffold(
        key: scaffoldKey,
        backgroundColor: getBackgroundColor(context),
      body: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 40,
          ),
          Align(
            alignment: AlignmentDirectional(1.00, 0.00),
            child: LogoutButton(),
          ),
          Row(
            children: [
              Expanded(
                  flex: 3,
                  child: Divider(
                    color: primaryColor,
                    thickness: 2,
                  )),
              Expanded(flex: 6, child: Divider()),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'accountSetup'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'whatServicesYouOffer'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'servicesOfferText'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    ListView.builder(
                      itemCount: _serviceList.length,
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                            onTap: () {
                              _serviceList.elementAt(index).selected =
                                  !_serviceList.elementAt(index).selected;

                              setState(() {});
                              Future.delayed(Duration(seconds: 2));

                              if (index == _serviceList.length - 1) {
                                _scrollController
                                  .animateTo(500,
                                      duration: Duration(seconds: 1),
                                      curve: Curves.bounceOut);
                              }
                              setState(() {});
                            },
                            child: ServiceWidget(
                                serviceModel: _serviceList.elementAt(index)));
                      },
                    ),
                    if (_serviceList.last.selected)
                      Column(
                        children: [
                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(
                              "otherServiceType".tr(),
                              style: TextStyle(fontFamily: "ReadexPro",
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: getTextColor(context)),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          SizedBox(
                            height: 50,
                            child: TextFormField(
                              controller: _serviceTypeController,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText:
                                    'otherServiceTypeHint'.tr(),
                                hintStyle: TextStyle(fontFamily: "ReadexPro",
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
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
                        ],
                      )
                  ],
                ),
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
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
            child: TextButton(
              onPressed: () async {
                if (_serviceList
                    .every((element) => element.selected == false)) {
                  Fluttertoast.showToast(msg:"selectError".tr() );
                  return;
                }
                if (_serviceList.elementAt(5).selected == true) {
                  if (_serviceTypeController.text.isEmpty) {
                    Fluttertoast.showToast(
                        msg: "otherServiceError".tr());
                    return;
                  }
                }

                print(_serviceList
                    .where((element) => element.selected == true)
                    .map((e) {
                  if (_serviceList.indexOf(e) != 5) {
                    return (_serviceList.indexOf(e) + 35);
                  } else {
                    return _serviceTypeController.text;
                  }
                }).toString());


                OnBoardingRequestModel obr = widget.data;
                obr.services=_serviceList
                    .where((element) => element.selected == true)
                    .map((e) {
                  if (_serviceList.indexOf(e) != 5) {
                    return (_serviceList.indexOf(e) + 35);
                  } else {
                    return _serviceTypeController.text;
                  }
                }).toList();

                checkOnboarding(obr, context);

              },
              style: TextButton.styleFrom(
                elevation: 5,
              ),
              child: Text('nextStep'.tr(), style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ),
          SizedBox(
            height: 5,
          ),
        ],
      ),
      );
  }
}

class ServiceWidget extends StatefulWidget {
  ServiceTypeModel serviceModel;

  ServiceWidget({super.key, required this.serviceModel});

  @override
  State<ServiceWidget> createState() => _ServiceWidgetState();
}

class _ServiceWidgetState extends State<ServiceWidget> {
  @override
  Widget build(BuildContext context) {
    bool selected = widget.serviceModel.selected;

    return Container(
      margin: EdgeInsets.symmetric(vertical: selected ? 10 : 11),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
              color: selected ? primaryColor : Colors.grey.shade300,
              width: selected ? 2 : 1)),
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: selected ? 10 : 11, vertical: 15),
        child: Row(
          children: [
            Image.asset(
              widget.serviceModel.asset,
              width: 50,
              height: 50,
            ),
            SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.serviceModel.title,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: getTextColor(context)),
                  ),
                  Text(
                    widget.serviceModel.subtitle,
                    maxLines: 2,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade600),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ServiceTypeModel {
  String asset;
  String title;
  String subtitle;
  bool selected;

  ServiceTypeModel(
      {required this.asset,
      required this.title,
      required this.subtitle,
      required this.selected});
}
