import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/circular_avatar.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';


class AddClientScreen extends StatefulWidget {
  const AddClientScreen({super.key});

  @override
  _AddClientScreenState createState() => _AddClientScreenState();
}

class _AddClientScreenState extends State<AddClientScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool _allowLogin = false;

  final TextEditingController _dateController = TextEditingController();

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
                      height: 15,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        'Add Client',
                        style: appFont(context,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: SizedBox(
                        height: 120,
                        width: 125,
                        child: Stack(
                          children: [

                            CircularAvatar(radius:60),
                            Align(
                                alignment: Alignment.bottomRight,
                                child: Container(
                                    height: 40,
                                    width: 40,
                                    decoration: BoxDecoration(
                                      color: primaryColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Icon(Icons.camera_alt_outlined,
                                          color: getCardColor(context), size: 22),
                                    )))
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child: Text(
                        "Full Name",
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
                        controller: fullNameController,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: 'Full Name',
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
                        controller: emailController,
                        obscureText: false,
                        decoration: InputDecoration(
                          hintText: 'Email',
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
                      height: 10,
                    ),
                    Row(
                      children: [
                        Switch(
                            value: _allowLogin,
                            onChanged: (val) {
                              setState(() {
                                _allowLogin = val;
                              });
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
                      height: 25,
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
                              controller: passwordController,
                              obscureText: false,
                              decoration: InputDecoration(
                                hintText: 'Password',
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
                    SizedBox(
                      height: 50,
                      width: 120,
                      child: Row(
                        children: [
                          Container(
                            height: 48,
                            width: 80,
                            padding: EdgeInsets.only(left: 10, bottom: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.horizontal(
                                    left: Radius.circular(6)),
                                border: Border.all(
                                  color: primaryColor,
                                  width: 0.6,
                                ),
                                color: getCardColor(context)),
                            child: DropdownButton<String>(
                              items: [
                                DropdownMenuItem(
                                  value: "+996",
                                  child: Text("+996"),
                                )
                              ],
                              isExpanded: true,
                              value: "+996",
                              underline: SizedBox.shrink(),
                              padding: EdgeInsets.only(top: 5),
                              style: appFont(context,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                              onChanged: (String? value) {},
                            ),
                          ),
                          Expanded(
                            child: TextFormField(
                              controller: phoneController,
                              obscureText: false,
                              decoration: InputDecoration(
                                labelText: 'Mobile Number',
                                hintText: 'Enter your mobile number here...',
                                labelStyle: appFont(context,
                                    fontSize: 14,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.grey),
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
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: darkGrey,
                                    width: 0.6,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: primaryColor,
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 0.3,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.red,
                                    width: 0.3,
                                  ),
                                  borderRadius: BorderRadius.horizontal(
                                      right: Radius.circular(6)),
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
                        ],
                      ),
                    ),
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
                        items: [
                          DropdownMenuItem(
                            value: "Male",
                            child: Text("Male"),
                          ),
                          DropdownMenuItem(
                            value: "Female",
                            child: Text("Female"),
                          ),
                        ],
                        isExpanded: true,
                        value: null,
                        hint: Text("Select..."),
                        underline: SizedBox.shrink(),
                        padding: EdgeInsets.only(top: 5),
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: getTextColor(context)),
                        onChanged: (String? value) {},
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
                                _dateController.text =
                                    results.first!.toString().substring(0, 11);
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
                        controller: TextEditingController(),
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
                Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(
                elevation: 5,
              ),
              child: Text('Done', style: TextStyle(fontSize: 18)),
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
