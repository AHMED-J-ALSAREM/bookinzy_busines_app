import 'dart:io';

import 'package:bookinzy/api/customers/add_customer_api.dart';
import 'package:bookinzy/api/customers/update_customer_api.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/customer_model.dart';
import 'package:bookinzy/providers/appointments_provider.dart';
import 'package:bookinzy/widgets/circle_image_button.dart';
import 'package:bookinzy/widgets/country_code_picker.dart';
import 'package:bookinzy/widgets/default_exit_sheet.dart';
import 'package:bookinzy/widgets/phone_number_field.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:image_picker/image_picker.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:provider/provider.dart';

class AddClientScreen extends StatefulWidget {
  CustomerModel? customerModel;
  bool isFromService;
  bool isFromAppointment;

  AddClientScreen({super.key, this.customerModel, this.isFromService = false, this.isFromAppointment = false});

  @override
  _AddClientScreenState createState() => _AddClientScreenState();
}

class _AddClientScreenState extends State<AddClientScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _professionController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _allowLogin = false;

  final ImagePicker _picker = ImagePicker();
  File? _imageFile;
  String selectedCode = "+966";

  final List<String> _locations = [];
  final List<String> _services = [];
  String? _selectedLocation;
  String? _selectedService;

  String selectedGender = "Male";

  final TextEditingController _dateController = TextEditingController();

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void getData() {
    if (widget.customerModel != null) {
      CustomerModel dd = widget.customerModel!;

      if (dd.phoneNumber != null) {
        if (dd.phoneNumber!.isNotEmpty) {
          print(dd.phoneNumber!);
          try {
            final frPhone0 = PhoneNumber.parse(dd.phoneNumber!);

            if (frPhone0.countryCode.isNotEmpty) {
              selectedCode = "+${frPhone0.countryCode}";
            }
            _phoneController.text = frPhone0.nsn;

            print('Country Code: +${frPhone0.countryCode}');
            //   print('National Number: $nationalNumber');
            print('National Number: ${frPhone0.isoCode.name}');
          } catch (e) {
            _phoneController.text = dd.phoneNumber!;
            print('Error parsing phone number: $e');
          }
        }
      }

      _firstNameController.text = dd.firstName ?? "";
      _lastNameController.text = dd.lastName ?? "";
      _emailController.text = dd.email ?? "";
      //  _phoneController.text = dd.phoneNumber ?? "";
      _dateController.text = dd.birthdate ?? "";
      selectedGender = dd.gender == "male" ? "Male" : "Female";
      _notesController.text = dd.notes ?? "";
      _passwordController.text = dd.password ?? "";

      if (dd.userId != null) {
        _allowLogin = true;
      }

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            SizedBox(
              height: 5,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(
                      widget.customerModel != null
                          ? "Edit Client"
                          : 'Add Client',
                      style: appFont(context,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: getTextColor(context), // Replace `getTextColor(context)`
                      ),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return const DefaultExitSheet();
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Icon(Icons.close, color: getIconColor(context), size: 28),
                  ),
                ),
              ],
            ),
            Divider(),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [

                      SizedBox(
                        height: 10,
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: CircleImageWithButton(
                          imageUrl: widget.customerModel?.profileImage,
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
                      SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "First Name",
                          style: appFont(context,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          controller: _firstNameController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'First Name',
                            hintStyle: appFont(context,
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
                          "Last Name",
                          style: appFont(context,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          controller: _lastNameController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Last Name',
                            hintStyle: appFont(context,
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
                      /* Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Profession",
                          style: appFont(context,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          controller: _professionController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Profession',
                            hintStyle: appFont(context,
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
                      ),*/
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Email",
                          style: appFont(context,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          controller: _emailController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Email',
                            hintStyle: appFont(context,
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
                            fillColor: getCardColor(context),
                          ),
                          style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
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
                                if (widget.customerModel?.userId == null) {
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
                            'Allow to Login',
                            style: appFont(context,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                            textAlign: TextAlign.start,
                          )
                        ],
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      if (_allowLogin)
                        Column(
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.00, 0.00),
                              child: Text(
                                "Password",
                                style: appFont(context,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: getTextColor(context)),
                              ),
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            SizedBox(
                              height: 50,
                              child: TextFormField(
                                controller: _passwordController,
                                obscureText: false,
                                enabled: widget.customerModel?.userId == null
                                    ? true
                                    : false,
                                decoration: InputDecoration(
                                  hintText: widget.customerModel?.userId == null
                                      ? "Enter Password"
                                      : "unchanged",
                                  hintStyle: appFont(context,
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
                          ],
                        ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Phone",
                          style: appFont(context,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      NormalPhoneField(selectedCode: selectedCode, controller: _phoneController,onTap: () async {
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
                          'Gender',
                          style: appFont(context,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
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
                            color: getCardColor(context)),
                        child: DropdownButton<String>(
                          items: ["Male", "Female"]
                              .map((e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ))
                              .toList(),
                          isExpanded: true,
                          value: selectedGender,
                          hint: Text("Select..."),
                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),
                          style: appFont(context,
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                          onChanged: (String? value) {
                            setState(() {
                              selectedGender = value ?? "Male";
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          'Date of Birth',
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
                          controller: _dateController,
                          onTap: () async {
                            List<DateTime?>? results =
                                await showCalendarDatePicker2Dialog(
                              context: context,
                              config:
                                  CalendarDatePicker2WithActionButtonsConfig(),
                              dialogSize: const Size(325, 400),
                              value: [],
                              borderRadius: BorderRadius.circular(15),
                            );

                            if (results != null) {
                              if (results.isNotEmpty) {
                                if (results.first != null) {
                                  _dateController.text = results.first!
                                      .toString()
                                      .substring(0, 11);
                                  setState(() {});
                                }
                              }
                            }
                          },
                          obscureText: false,
                          //  enabled: false,
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: 'Select a Date...',
                            hintStyle: appFont(context,
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
                            prefixIcon: Icon(Icons.calendar_month, color: getIconColor(context),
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
                      SizedBox(
                        height: 25,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Note",
                          style: appFont(context,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        child: TextFormField(
                          controller: _notesController,
                          obscureText: false,
                          maxLines: 5,
                          decoration: InputDecoration(
                            hintText: '',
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
                        height: 25,
                      ),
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
                  if (_firstNameController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "First name is required");
                    return;
                  }
                  if (_emailController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Email is required");
                    return;
                  }
                  if (_allowLogin) {
                    if (widget.customerModel?.userId == null) {
                      if (_passwordController.text.isEmpty) {
                        Fluttertoast.showToast(msg: "Password is required");
                        return;
                      }
                    }
                  }

                  if (_phoneController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Phone is required");
                    return;
                  }
                  /*  if (_notesController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Phone is required");
                    return;
                  }*/

                  if (widget.customerModel == null) {
                    Map<String, String> data = {
                      'first_name': _firstNameController.text,
                      'last_name': _lastNameController.text,
                      'email': _emailController.text,
                      //  'phone_number': selectedCode + _phoneController.text.trim(),
                      "birthdate": _dateController.text.trim(),
                      "gender": selectedGender.toLowerCase(),
                      'is_active': 1.toString(),
                      "notes": _notesController.text,
                    };

                    if (_phoneController.text.isNotEmpty) {
                      data.addAll({
                        'phone_number': selectedCode +
                            _phoneController.text
                                .trim()
                                .replaceFirst(RegExp(r'^0+'), ''),
                      });
                    }

                    if (widget.customerModel?.userId == null) {
                      if (_allowLogin) {
                        print("call");
                        data.addAll({"password": _passwordController.text});
                      }
                    }
                    bool? isAdded = await addCustomerApi(data, _imageFile);
                    if (isAdded != null) {
                      Fluttertoast.showToast(msg: "Customer added success");
                      if(widget.isFromAppointment){
                        print("11");
                        Future.delayed(Duration(milliseconds: 500));
                        await Provider.of<AppointmentProvider>(context,listen: false).fetchCustomers();

                        print("22");
                        Future.delayed(Duration(milliseconds: 500));
                        CustomerModel? cus = Provider.of<AppointmentProvider>(context,listen: false).customers
                            .where((element) => element.email == _emailController.text)
                            .firstOrNull;
                        if (cus != null) Provider.of<AppointmentProvider>(context,listen: false).selectCustomer(cus);
                        Navigator.of(context).pop();

                        print("33");
                      }else{
                        Navigator.pop(context, true);

                      }
                    } else {
                      Fluttertoast.showToast(msg: "Error");
                    }
                  } else {
                    Map<String, String> data = {
                      'first_name': _firstNameController.text,
                      'last_name': _lastNameController.text,
                      'email': _emailController.text,
                      //'phone_number': selectedCode + _phoneController.text.trim(),
                      "birthdate": _dateController.text.trim(),
                      "gender": selectedGender.toLowerCase(),
                      'is_active': 1.toString(),
                      "notes": _notesController.text,
                    };
                    if (_phoneController.text.isNotEmpty) {
                      data.addAll({
                        'phone_number': selectedCode +
                            _phoneController.text
                                .trim()
                                .replaceFirst(RegExp(r'^0+'), ''),
                      });
                    }
                    if (_allowLogin) {
                      print("call");
                      data.addAll({"password": _passwordController.text});
                    }
                    bool? customerId = await updateCustomerApi(data, _imageFile,
                        widget.customerModel?.id.toString() ?? "");
                    print(widget.customerModel!.id!);
                    if (customerId != null) {
                      //  print(staffId + "HELL");
                      Fluttertoast.showToast(msg: "Customer Updated success");
                      Navigator.of(context).pop(true);
                    } else {
                      Fluttertoast.showToast(msg: "Error");
                    }
                  }
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child: Text(widget.customerModel != null ? "Save" : 'Create',
                    style: TextStyle(fontSize: 18, color: getCardColor(context))),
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
