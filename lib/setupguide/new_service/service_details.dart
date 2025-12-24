import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/widgets/circle_image_button.dart';
import 'package:bookinzy/widgets/text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';

class ServiceDetailsTab extends StatefulWidget {
  List<ServiceCategoryModel> categories;
  ServiceCategoryModel? selectedCategory;
  void Function(ServiceCategoryModel?)? onChangedCategory;
  TextEditingController nameController;
  TextEditingController priceController;

  TextEditingController depositController;
  String? depositType;
  bool deposit;
  void Function(bool)? onChangedDeposit;
  void Function(String?)? onChangedDepositType;

  Duration? selectedDuration;
  void Function(Duration?)? onChangedDuration;

  Duration? selectedTimeslot;
  void Function(Duration?)? onChangedTimeslot;

  Duration? selectedBufferBefore;
  void Function(Duration?)? onChangedBufferBefore;

  Duration? selectedBufferAfter;
  void Function(Duration?)? onChangedBufferAfter;

  bool hidePrice;
  void Function(bool)? onChangedHidePrice;

  bool hideDuration;
  void Function(bool)? onChangedHideDuration;

  bool isRecurring;
  void Function(bool)? onChangedIsRecurring;

  String? repeatType;
  void Function(String?)? onChangedRepeatType;

  bool fixedFullPeriod = false;
  void Function(bool)? onChangedFixedFullPeriod;
  TextEditingController fixedFullPeriodValueController =
      TextEditingController();
  String? fixedFullPeriodType;
  void Function(String?)? onChangedFixedFullPeriodType;

  bool fixedFrequency = false;
  void Function(bool)? onChangedFixedFrequency;
  TextEditingController fixedFrequencyValueController = TextEditingController();

  // String? fixedFrequencyType;

  String? paymentType;
  void Function(String?)? onChangedPaymentType;

  String? selectedCapacity;
  void Function(String?)? onChangedSelectedCapacity;

  TextEditingController capacityController = TextEditingController();

  bool bringPeople = false;
  void Function(bool)? onChangedBringPeople;

  TextEditingController descriptionController = TextEditingController();

  File? imageFile;
  void Function(File) updateImage;

  String? selectedColor;
  void Function(String) updateColor;

  ServiceDetailsTab({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onChangedCategory,
    required this.nameController,
    required this.priceController,
    required this.depositController,
    required this.depositType,
    required this.deposit,
    required this.onChangedDeposit,
    required this.onChangedDepositType,
    required this.selectedDuration,
    required this.onChangedDuration,
    required this.selectedTimeslot,
    required this.onChangedTimeslot,
    required this.selectedBufferBefore,
    required this.onChangedBufferBefore,
    required this.selectedBufferAfter,
    required this.onChangedBufferAfter,
    required this.hidePrice,
    required this.onChangedHidePrice,
    required this.hideDuration,
    required this.onChangedHideDuration,
    required this.isRecurring,
    required this.onChangedIsRecurring,
    required this.repeatType,
    required this.onChangedRepeatType,
    required this.fixedFullPeriod,
    required this.onChangedFixedFullPeriod,
    required this.fixedFullPeriodValueController,
    required this.fixedFullPeriodType,
    required this.onChangedFixedFullPeriodType,
    required this.fixedFrequency,
    required this.onChangedFixedFrequency,
    required this.fixedFrequencyValueController,
    // required this.fixedFrequencyType,
    required this.paymentType,
    required this.onChangedPaymentType,
    required this.selectedCapacity,
    required this.onChangedSelectedCapacity,
    required this.capacityController,
    required this.bringPeople,
    required this.onChangedBringPeople,
    required this.descriptionController,
    required this.imageFile,
    required this.updateImage,
    required this.selectedColor,
    required this.updateColor,
  });

  @override
  State<ServiceDetailsTab> createState() => _ServiceDetailsTabState();
}

class _ServiceDetailsTabState extends State<ServiceDetailsTab> {
  final List<Color> colors = [
    Color(0xFF53D56C), // Selected color
    Colors.lightBlue,
    Colors.orange,
    Colors.purple,
    Colors.blue,
  ];

  final ImagePicker _picker = ImagePicker();

  final List<Duration> _timeSlot = [
    Duration(minutes: 1),
    Duration(minutes: 2),
    Duration(minutes: 3),
    Duration(minutes: 4),
    Duration(minutes: 5),
    Duration(minutes: 10),
    Duration(minutes: 12),
    Duration(minutes: 15),
    Duration(minutes: 20),
    Duration(minutes: 25),
    Duration(minutes: 30),
    Duration(minutes: 35),
    Duration(minutes: 40),
    Duration(minutes: 45),
    Duration(minutes: 50),
    Duration(minutes: 55),
    Duration(hours: 1),
    Duration(hours: 1, minutes: 30),
    Duration(hours: 2),
    Duration(hours: 2, minutes: 30),
    Duration(hours: 3),
    Duration(hours: 3, minutes: 30),
    Duration(hours: 4),
    Duration(hours: 4, minutes: 30),
    Duration(hours: 5),
  ];
  final List<Duration> _durations = [
    Duration(minutes: 30),
    Duration(hours: 1),
    Duration(hours: 1, minutes: 30),
    Duration(hours: 2),
    Duration(hours: 2, minutes: 30),
    Duration(hours: 3),
    Duration(hours: 3, minutes: 30),
    Duration(hours: 4),
    Duration(hours: 4, minutes: 30),
    Duration(hours: 5),
    Duration(hours: 5, minutes: 30),
    Duration(hours: 6),
    Duration(hours: 6, minutes: 30),
    Duration(hours: 7),
    Duration(hours: 7, minutes: 30),
    Duration(hours: 8),
    Duration(hours: 8, minutes: 30),
    Duration(hours: 9),
    Duration(hours: 9, minutes: 30),
    Duration(hours: 10),
    Duration(hours: 10, minutes: 30),
    Duration(hours: 11),
    Duration(hours: 11, minutes: 30),
    Duration(hours: 12),
    Duration(hours: 12, minutes: 30),
    Duration(hours: 13),
    Duration(hours: 13, minutes: 30),
    Duration(hours: 14),
    Duration(hours: 14, minutes: 30),
    Duration(hours: 15),
    Duration(hours: 15, minutes: 30),
    Duration(hours: 16),
    Duration(hours: 16, minutes: 30),
    Duration(hours: 17),
    Duration(hours: 17, minutes: 30),
    Duration(hours: 18),
    Duration(hours: 18, minutes: 30),
    Duration(hours: 19),
    Duration(hours: 19, minutes: 30),
    Duration(hours: 20),
    Duration(hours: 20, minutes: 30),
    Duration(hours: 21),
    Duration(hours: 21, minutes: 30),
    Duration(hours: 22),
    Duration(hours: 22, minutes: 30),
    Duration(hours: 23),
    Duration(hours: 23, minutes: 30),
    ...List.generate(31, (index) => Duration(days: index + 1))
  ];

  @override
  void initState() {
    initData();

    super.initState();
  }

  void initData() {
    if (widget.selectedColor != null) {
      if (!colors.contains(colorFromHexFlutter(widget.selectedColor!))) {
        colors.add(colorFromHexFlutter(widget.selectedColor!));
      }
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: CircleImageWithButton(
              //  imageUrl: widget.customerModel?.profileImage,
              imageFile: widget.imageFile,

              onTap: () async {
                // pickImage();
                XFile? pickedImage =
                    await _picker.pickImage(source: ImageSource.gallery);
                if (pickedImage != null) {
                  widget.updateImage(File(pickedImage.path));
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
              "Set Colors for Calender",
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(height: 10),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.start,
            runSpacing: 8,
            children: colors.map((color) {
              return GestureDetector(
                onTap: () {
                  widget.updateColor(colorToHex(color));
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: color,
                    child: widget.selectedColor == colorToHex(color)
                        ? Icon(Icons.check, color: Colors.white)
                        : null,
                  ),
                ),
              );
            }).toList()
              ..add(
                GestureDetector(
                  onTap: () {
                    pickColor(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      child: Icon(Icons.add, color: Colors.black),
                    ),
                  ),
                ),
              ),
          ),
          SizedBox(
            height: 20,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "serviceName".tr(),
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
            height: 50,
            child: NormalTextField(
              controller: widget.nameController,
              hintText: 'enterServiceName'.tr(),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "serviceCategory".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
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
            child: DropdownButton<ServiceCategoryModel>(
              items: widget.categories
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e.name ?? ""),
                      ))
                  .toList(),
              isExpanded: true,
              hint: Text("choose".tr()),
              value: widget.selectedCategory,
              underline: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 5),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              onChanged: widget.onChangedCategory,
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "price".tr(),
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
            height: 50,
            child: NormalTextField(
              controller: widget.priceController,
              hintText: '0.00',
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d{0,6}(?:[\.,]\d{0,2})?$'),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Switch(value: widget.deposit, onChanged: widget.onChangedDeposit),
              SizedBox(
                width: 10,
              ),
              Expanded(
                child: Text(
                  'activateDepositFeature'.tr(),
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textDarkBlue),
                  textAlign: TextAlign.start,
                ),
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Align(
            alignment: AlignmentDirectional(0.00, 0.00),
            child: Text(
              'makeDepositMandatory'.tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 14,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              textAlign: TextAlign.start,
            ),
          ),
          if (widget.deposit)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 10,
                ),
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "deposit".tr(),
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
                  height: 50,
                  child: Row(
                    children: [
                      Expanded(
                        child: NormalTextField(
                          controller: widget.depositController,
                          hintText: '0.00',
                          keyboardType:
                              TextInputType.numberWithOptions(decimal: true),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d{0,6}(?:[\.,]\d{0,2})?$'),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 50,
                          padding: EdgeInsets.only(left: 10, bottom: 5),
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(6)),
                              border: Border.all(
                                color: primaryColor,
                                width: 0.6,
                              ),
                              color: Colors.white),
                          child: DropdownButton<String>(
                            items: ["percent", "SAR"]
                                .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e == "percent" ? "%" : e),
                                    ))
                                .toList(),
                            isExpanded: true,
                            hint: Text("choose".tr()),
                            value: widget.depositType,
                            underline: SizedBox.shrink(),
                            padding: EdgeInsets.only(top: 5),
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: textDarkBlue),
                            onChanged: widget.onChangedDepositType,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "duration".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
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
              child: DropdownButtonHideUnderline(
                child: GestureDetector(
                  onTap: () =>
                      _showDurationDropdown(context, _durations, (duration) {
                    widget.onChangedDuration!(duration); // Handle selection
                    Navigator.pop(context); // Close the dialog
                  }),
                  child: Container(
                    padding: EdgeInsets.only(top: 5),
                    child: Row(
                      children: [
                        Text(
                          widget.selectedDuration != null
                              ? getDurationText(widget.selectedDuration)
                              : "choose".tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: textDarkBlue,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, color: textDarkBlue),
                      ],
                    ),
                  ),
                ),
              )),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "timeSlotLength".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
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
              child: DropdownButtonHideUnderline(
                child: GestureDetector(
                  onTap: () =>
                      _showDurationDropdown(context, _timeSlot, (duration) {
                        widget.onChangedTimeslot!(duration); // Handle selection
                        Navigator.pop(context); // Close the dialog
                      }),
                  child: Container(
                    padding: EdgeInsets.only(top: 5),
                    child: Row(
                      children: [
                        Text(
                          widget.selectedTimeslot != null
                              ? getDurationText(widget.selectedTimeslot)
                              : "choose".tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: textDarkBlue,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, color: textDarkBlue),
                      ],
                    ),
                  ),
                ),
              )),
          /*Container(
            height: 50,
            padding: EdgeInsets.only(left: 10, bottom: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                border: Border.all(
                  color: primaryColor,
                  width: 0.6,
                ),
                color: Colors.white),
            child: DropdownButton<Duration>(
              items: _timeSlot
                  .map((e) => DropdownMenuItem(
                        child: Text(getDurationText(e)),
                        value: e,
                      ))
                  .toList(),
              isExpanded: true,
              hint: Text("choose".tr()),
              value: widget.selectedTimeslot,
              underline: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 5),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              onChanged: widget.onChangedTimeslot,
            ),
          ),*/
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "bufferTimeBefore".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
          ),  Container(
              height: 50,
              padding: EdgeInsets.only(left: 10, bottom: 5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(6)),
                  border: Border.all(
                    color: primaryColor,
                    width: 0.6,
                  ),
                  color: Colors.white),
              child: DropdownButtonHideUnderline(
                child: GestureDetector(
                  onTap: () =>
                      _showDurationDropdown(context, [Duration(), ..._durations], (duration) {
                        widget.onChangedBufferBefore!(duration); // Handle selection
                        Navigator.pop(context); // Close the dialog
                      }),
                  child: Container(
                    padding: EdgeInsets.only(top: 5),
                    child: Row(
                      children: [
                        Text(
                          widget.selectedBufferBefore != null
                              ? getDurationText(widget.selectedBufferBefore)
                              : "choose".tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: textDarkBlue,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, color: textDarkBlue),
                      ],
                    ),
                  ),
                ),
              )),
        /*  Container(
            height: 50,
            padding: EdgeInsets.only(left: 10, bottom: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                border: Border.all(
                  color: primaryColor,
                  width: 0.6,
                ),
                color: Colors.white),
            child: DropdownButton<Duration>(
              items: [Duration(), ..._durations]
                  .map((e) => DropdownMenuItem<Duration>(
                        child: Text(getDurationText(e)),
                        value: e,
                      ))
                  .toList(),
              isExpanded: true,
              hint: Text("choose".tr()),
              value: widget.selectedBufferBefore,
              underline: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 5),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              onChanged: widget.onChangedBufferBefore,
            ),
          ),*/
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "bufferTimeAfter".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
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
              child: DropdownButtonHideUnderline(
                child: GestureDetector(
                  onTap: () =>
                      _showDurationDropdown(context, [Duration(), ..._durations], (duration) {
                        widget.onChangedBufferAfter!(duration); // Handle selection
                        Navigator.pop(context); // Close the dialog
                      }),
                  child: Container(
                    padding: EdgeInsets.only(top: 5),
                    child: Row(
                      children: [
                        Text(
                          widget.selectedBufferAfter != null
                              ? getDurationText(widget.selectedBufferAfter)
                              : "choose".tr(),
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: textDarkBlue,
                          ),
                        ),
                        Icon(Icons.arrow_drop_down, color: textDarkBlue),
                      ],
                    ),
                  ),
                ),
              )),
        /*  Container(
            height: 50,
            padding: EdgeInsets.only(left: 10, bottom: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                border: Border.all(
                  color: primaryColor,
                  width: 0.6,
                ),
                color: Colors.white),
            child: DropdownButton<Duration>(
              items: [Duration(), ..._durations]
                  .map((e) => DropdownMenuItem<Duration>(
                        child: Text(getDurationText(e)),
                        value: e,
                      ))
                  .toList(),
              isExpanded: true,
              hint: Text("choose".tr()),
              value: widget.selectedBufferAfter,
              underline: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 5),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              onChanged: widget.onChangedBufferAfter,
            ),
          ),*/
          SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Switch(
                  value: widget.hidePrice,
                  onChanged: widget.onChangedHidePrice),
              SizedBox(
                width: 10,
              ),
              Text(
                'hidePriceInBookingPanel'.tr(),
                style: TextStyle(fontFamily: "ReadexPro",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textDarkBlue),
                textAlign: TextAlign.start,
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Switch(
                  value: widget.hideDuration,
                  onChanged: widget.onChangedHideDuration),
              SizedBox(
                width: 10,
              ),
              Text(
                'hideDurationInBookingPanel'.tr(),
                style: TextStyle(fontFamily: "ReadexPro",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textDarkBlue),
                textAlign: TextAlign.start,
              )
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Switch(
                  value: widget.isRecurring,
                  onChanged: widget.onChangedIsRecurring),
              SizedBox(
                width: 10,
              ),
              Text(
                'recurring'.tr(),
                style: TextStyle(fontFamily: "ReadexPro",
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textDarkBlue),
                textAlign: TextAlign.start,
              )
            ],
          ),
          if (widget.isRecurring)
            Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        "repeat".tr(),
                        textAlign: TextAlign.start,
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: textDarkBlue),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      flex: 2,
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
                        child: DropdownButton<String>(
                          items: ["Monthly", "Weekly", "Daily"]
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          isExpanded: true,
                          hint: Text("choose".tr()),
                          value: widget.repeatType,
                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: textDarkBlue),
                          onChanged: widget.onChangedRepeatType,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Switch(
                        value: widget.fixedFullPeriod,
                        onChanged: widget.onChangedFixedFullPeriod),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'fixedFullPeriod'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textDarkBlue),
                      textAlign: TextAlign.start,
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                if (widget.fixedFullPeriod)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            Expanded(
                              child: NormalTextField(
                                controller:
                                    widget.fixedFullPeriodValueController,
                                hintText: '0',
                                keyboardType: TextInputType.numberWithOptions(
                                    signed: true),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                height: 50,
                                padding: EdgeInsets.only(left: 10, bottom: 5),
                                decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(6)),
                                    border: Border.all(
                                      color: primaryColor,
                                      width: 0.6,
                                    ),
                                    color: Colors.white),
                                child: DropdownButton<String>(
                                  items: ["Month", "Week", "Days", "Time's"]
                                      .map((e) => DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          ))
                                      .toList(),
                                  isExpanded: true,
                                  hint: Text("choose".tr()),
                                  value: widget.fixedFullPeriodType,
                                  underline: SizedBox.shrink(),
                                  padding: EdgeInsets.only(top: 5),
                                  style: TextStyle(fontFamily: "ReadexPro",
                                      fontSize: 16,
                                      fontWeight: FontWeight.normal,
                                      color: textDarkBlue),
                                  onChanged:
                                      widget.onChangedFixedFullPeriodType,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Switch(
                        value: widget.fixedFrequency,
                        onChanged: widget.onChangedFixedFrequency),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'fixedFrequency'.tr(),
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textDarkBlue),
                      textAlign: TextAlign.start,
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                if (widget.fixedFrequency)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 50,
                        child: Row(
                          children: [
                            Expanded(
                              child: NormalTextField(
                                controller:
                                    widget.fixedFrequencyValueController,
                                hintText: '0',
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        signed: true),
                              ),
                            ),
                            Expanded(
                              child: NormalTextField(
                                controller: TextEditingController(),
                                enabled: false,
                                hintText: widget.repeatType == "Daily"
                                    ? 'Every n day(s)'
                                    : widget.repeatType == "Monthly"
                                        ? "time's per month"
                                        : "time's per week",
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        signed: true),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "payment".tr(),
                    textAlign: TextAlign.start,
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: textDarkBlue),
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                  //  height: 50,
                  padding: EdgeInsets.only(left: 10, bottom: 5),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                      border: Border.all(
                        color: primaryColor,
                        width: 0.6,
                      ),
                      color: Colors.white),
                  child: DropdownButton<String>(
                    items: [
                      "The Customer pays separately for each appointment",
                      "The Customer pays full amount of recurring appointments"
                    ]
                        .map((e) => DropdownMenuItem(
                              value: e,
                              child: Text(e),
                            ))
                        .toList(),
                    isExpanded: true,
                    hint: Text("choose".tr()),
                    value: widget.paymentType,
                    underline: SizedBox.shrink(),
                    padding: EdgeInsets.only(top: 5),
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                        color: textDarkBlue),
                    onChanged: widget.onChangedPaymentType,
                  ),
                ),
              ],
            ),
          SizedBox(
            height: 30,
          ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "capacity".tr(),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textDarkBlue),
            ),
          ),
          SizedBox(
            height: 10,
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
            child: DropdownButton<String>(
              items: ["Alone", "Group"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              isExpanded: true,
              hint: Text("choose".tr()),
              value: widget.selectedCapacity,
              underline: SizedBox.shrink(),
              padding: EdgeInsets.only(top: 5),
              style: TextStyle(fontFamily: "ReadexPro",
                  fontSize: 16,
                  fontWeight: FontWeight.normal,
                  color: textDarkBlue),
              onChanged: widget.onChangedSelectedCapacity,
            ),
          ),
          SizedBox(
            height: 30,
          ),
          if (widget.selectedCapacity == "Group")
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Text(
                    "maxCapacity".tr(),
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
                  height: 50,
                  child: NormalTextField(
                    controller: widget.capacityController,
                    hintText: 'capacity'.tr(),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Switch(
                        value: widget.bringPeople,
                        onChanged: widget.onChangedBringPeople),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'enableBringPeople'.tr(),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: textDarkBlue),
                        textAlign: TextAlign.start,
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          Align(
            alignment: AlignmentDirectional(-1.00, 0.00),
            child: Text(
              "serviceDescription".tr(),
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
              controller: widget.descriptionController,
              hintText: 'addShortDescription'.tr(),
              maxLines: 5,
              maxLength: 1000,
            ),
          ),
        ],
      ),
    );
  }

  void _showDurationDropdown(BuildContext context, List<Duration> durations,
      void Function(Duration duration) onTap) {
    showDialog(
      context: context,
      barrierColor: Colors.black54, // Dark background on top and bottom
      builder: (BuildContext context) {
        return Dialog(
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height *
                  0.5, // Limit height to half the screen
              maxWidth: MediaQuery.of(context).size.width,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: durations.map((duration) {
                  return ListTile(
                    title: Text(getDurationText(duration)),
                    onTap: () {
                      onTap(duration); // Close the dialog
                    },
                  );
                }).toList(),
              ),
            ),
          ),
        );
      },
    );
  }

  void pickColor(BuildContext context) {
    Color pickerColor = Colors.green; // default color in picker
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Pick a color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: pickerColor,
              onColorChanged: (Color color) {
                pickerColor = color;
              },
              showLabel: true,
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text(
                'Cancel',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(
                'Select',
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                colors.add(pickerColor);
                setState(() {
                  // Add the selected color to palette
                });
                Navigator.of(context).pop();
                widget.updateColor(colorToHexFlutter(pickerColor));
              },
            ),
          ],
        );
      },
    );
  }
}
