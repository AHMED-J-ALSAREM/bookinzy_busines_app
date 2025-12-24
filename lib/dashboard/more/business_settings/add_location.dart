import 'dart:io';

import 'package:bookinzy/api/location/addlocation.dart';
import 'package:bookinzy/api/location/updatelocation.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/location_model.dart';
import 'package:bookinzy/onboarding/map_screen.dart';
import 'package:bookinzy/widgets/circle_image_button.dart';
import 'package:bookinzy/widgets/country_code_picker.dart';
import 'package:bookinzy/widgets/phone_number_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:image_picker/image_picker.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class AddLocationScreen extends StatefulWidget {
  LocationModel? location;

  AddLocationScreen({super.key, this.location});

  @override
  _AddLocationScreenState createState() => _AddLocationScreenState();
}

class _AddLocationScreenState extends State<AddLocationScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController notesController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  bool checkboxValue = true;

  String selectedCode = "+966";
  Map<String, String> values = <String, String>{};

  final ImagePicker _picker = ImagePicker();
  File? _imageFile;

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getData() async {
    if (widget.location != null) {
      if (widget.location!.phoneNumber != null) {
      if (widget.location!.phoneNumber!.isNotEmpty) {
        print(widget.location!.phoneNumber!);
        try {
          final frPhone0 = PhoneNumber.parse(widget.location!.phoneNumber!);

          if(frPhone0.countryCode.isNotEmpty){
            selectedCode = "+${frPhone0.countryCode}";

          }
          phoneController.text = frPhone0.nsn;

          print('Country Code: +${frPhone0.countryCode}');
       //   print('National Number: $nationalNumber');
          print('National Number: ${frPhone0.isoCode.name}');
        } catch (e) {
          phoneController.text = widget.location!.phoneNumber!;
          print('Error parsing phone number: $e');
        }
        }
      }

      nameController.text = widget.location!.name ?? "";
     // phoneController.text = widget.location!.phoneNumber ?? "";
      notesController.text = widget.location!.notes ?? "";
      locationController.text = widget.location!.address ?? "";
      values = {
        "address": widget.location!.address ?? "",
        "longitude": widget.location!.longitude ?? "",
        "latitude": widget.location!.latitude ?? ""
      };
      checkboxValue = widget.location!.isActive == "0" ? false : true;
      setState(() {});
    }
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
                      widget.location == null
                          ? 'Add New Location'
                          : 'Update Location',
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
          SizedBox(
            height: 10,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: CircleImageWithButton(
                        imageUrl: widget.location?.image,
                        imageFile: _imageFile,

                        onTap: () async {
                          // pickImage();
                          XFile? pickedImage = await _picker.pickImage(
                              source: ImageSource.gallery);
                          if (pickedImage != null) {
                            setState(() {
                              _imageFile = File(pickedImage.path);
                            });
                          }
                        },),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 5),
                      child: Text(
                        'Location Image',
                        style: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "Location Name",
                        style: appFont(context,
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
                        controller: nameController,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: 'Enter your location name ...',
                          hintStyle: appFont(context,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12),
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
                    SizedBox(
                      height: 25,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "Phone Number",
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    NormalPhoneField(selectedCode: selectedCode, controller: phoneController,onTap: () async {
                      final picked =await selectCountryCode(context);
                      // Null check
                      if (picked != null) {
                        setState(() {
                          selectedCode = picked.dialCode;
                        });
                      }
                    },),
                    SizedBox(
                      height: 25,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "Location Address",
                        style: appFont(context,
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
                        controller: locationController,
                        obscureText: false,
                        readOnly: true,
                        onTap: () async {
                          Map<String, String>? map = await Navigator.of(context)
                              .push(CupertinoPageRoute(
                                  builder: (context) => MapScreen(
                                      title: "Select Business Address")));

                          if (map != null) {
                            setState(() {
                              values = map;
                              locationController.text = map['address'] ?? "";
                            });
                          }
                        },
                        decoration: InputDecoration(
                          hintText: 'Enter your location here...',
                          hintStyle: appFont(context,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey),
                          prefixIcon: Icon(Icons.location_on_outlined, color: getIconColor(context),
                          ),
                          contentPadding: EdgeInsets.symmetric(horizontal: 12),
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
                    SizedBox(
                      height: 5,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Theme(
                          data: ThemeData(
                            checkboxTheme: CheckboxThemeData(
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            unselectedWidgetColor: Colors.grey,
                          ),
                          child: Checkbox(
                            value: checkboxValue,
                            onChanged: (newValue) async {
                              setState(() => checkboxValue = newValue!);
                            },
                            activeColor: primaryColor,
                            checkColor: getCardColor(context),
                          ),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(6.0),
                            child: Text(
                              "Activate this location",
                              style: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "Notes",
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    SizedBox(
                      child: TextFormField(
                        controller: notesController,
                        obscureText: false,
                        maxLines: 5,
                        maxLength: 1000,
                        decoration: InputDecoration(
                          hintText: 'Add a short note...',
                          hintStyle: appFont(context,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                              color: Colors.grey),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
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
                    SizedBox(
                      height: 20,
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
                if (widget.location == null) {
                  if (nameController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Location name is required");
                  } else {
                    if(phoneController.text.isNotEmpty){
                      values.addAll({ 'phone_number':
                      selectedCode + phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''),});
                    }
                    bool? check = await addLocationApi(
                        values
                          ..addAll({
                            'name': nameController.text,

                            'notes': notesController.text,
                            'is_active': checkboxValue == false ? "0" : "1",
                          }),
                        _imageFile);
                    if (check == true) {
                      Fluttertoast.showToast(msg: "Location added success");
                      Navigator.of(context).pop(true);
                    } else {
                      Fluttertoast.showToast(msg: "Error");
                    }
                  }
                } else {
                  if (nameController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Location name is required");
                  } else {

                    if(phoneController.text.isNotEmpty){
                      values.addAll({ 'phone_number':
                      selectedCode + phoneController.text.trim().replaceFirst(RegExp(r'^0+'), ''),});
                    }

                    bool? check = await updateLocationApi(
                        values
                          ..addAll({
                            'name': nameController.text,
                            'notes': notesController.text,
                            'is_active': checkboxValue == false ? "0" : "1",
                          }),
                        _imageFile,
                        widget.location!.id.toString());
                    if (check == true) {
                      Fluttertoast.showToast(msg: "Location updated success");
                      Navigator.of(context).pop(true);
                    } else {
                      Fluttertoast.showToast(msg: "Error");
                    }
                  }
                }
              },
              style: TextButton.styleFrom(
                elevation: 5,
              ),
              child: Text('Done',
                  style: TextStyle(fontSize: 18, color: getCardColor(context))),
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
