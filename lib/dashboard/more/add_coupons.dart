import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/default_exit_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class AddCouponsScreen extends StatefulWidget {
  const AddCouponsScreen({super.key});

  @override
  State<AddCouponsScreen> createState() => _AddCouponsScreenState();
}

class _AddCouponsScreenState extends State<AddCouponsScreen> {


  TextEditingController fullNameController = TextEditingController();
  TextEditingController professionController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  final bool _allowLogin = false;

  String? _selectedCategory;

  final List<String> _categories = ["Hair", "Shave", "Massage"];


  final TextEditingController _dateController= TextEditingController();


  String? selectedTime2;

  bool checkboxValue = false;


  List<String> times = generateTimeSlots();


  @override
  Widget build(BuildContext context) {
    return  Scaffold(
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
                    //    Navigator.of(context).pop();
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
                      'Add Coupon',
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



          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Code',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: TextEditingController(),
                      obscureText: false,
                      keyboardType:
                      TextInputType.numberWithOptions(
                          signed: true),
                      decoration: InputDecoration(
                        hintText: 'ALSHIFA',
                        hintStyle: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 12),
                        disabledBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedErrorBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        filled: true,
                        fillColor: getCardColor(context),
                      ),
                      style: appFont(context,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Discount',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: TextEditingController(),
                            obscureText: false,
                            keyboardType:
                            TextInputType.numberWithOptions(
                                signed: true),
                            decoration: InputDecoration(
                              hintText: '0',
                              hintStyle: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.normal,
                                  color: Colors.grey),
                              contentPadding:
                              EdgeInsets.symmetric(
                                  horizontal: 12),
                              disabledBorder:
                              OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: darkGrey,
                                  width: 0.6,
                                ),
                                borderRadius:
                                BorderRadius.circular(6),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: darkGrey,
                                  width: 0.6,
                                ),
                                borderRadius:
                                BorderRadius.circular(6),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: primaryColor,
                                  width: 1,
                                ),
                                borderRadius:
                                BorderRadius.circular(6),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.red,
                                  width: 0.3,
                                ),
                                borderRadius:
                                BorderRadius.circular(6),
                              ),
                              focusedErrorBorder:
                              OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.red,
                                  width: 0.3,
                                ),
                                borderRadius:
                                BorderRadius.circular(6),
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
                        SizedBox(width: 10,),
                        Expanded(
                          child: Container(
                            height: 50,
                            padding: EdgeInsets.only(
                                left: 10, bottom: 5),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.all(
                                    Radius.circular(6)),
                                border: Border.all(
                                  color: primaryColor,
                                  width: 0.6,
                                ),
                                color: getCardColor(context)),
                            child: DropdownButton<String>(
                              items: ["%", "SAR"]
                                  .map((e) => DropdownMenuItem(
                                value: e,
                                child: Text(e),
                              ))
                                  .toList(),
                              isExpanded: true,
                              hint: Text("choose".tr()),
                              value: "SAR",
                              underline: SizedBox.shrink(),
                              padding: EdgeInsets.only(top: 5),
                              style: appFont(context,
                                  fontSize: 16,
                                  fontWeight: FontWeight.normal,
                                  color: getTextColor(context)),
                              onChanged: (String? value) {
                                // setState(() {
                                //   _selectedCapacity = value!;
                                // });
                              },
                            ),
                          ),
                        )
                      ],
                    ),

                    SizedBox(
                      height: 20,
                    ),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Applies date from',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: TextEditingController(),
                      obscureText: false,
                      keyboardType:
                      TextInputType.numberWithOptions(
                          signed: true),
                      decoration: InputDecoration(
                        hintText: 'Lifetime',
                        hintStyle: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 12),
                        disabledBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedErrorBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        filled: true,
                        fillColor: getCardColor(context),
                      ),
                      style: appFont(context,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Applies date to',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: TextEditingController(),
                      obscureText: false,
                      keyboardType:
                      TextInputType.numberWithOptions(
                          signed: true),
                      decoration: InputDecoration(
                        hintText: 'Lifetime',
                        hintStyle: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 12),
                        disabledBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedErrorBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        filled: true,
                        fillColor: getCardColor(context),
                      ),
                      style: appFont(context,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Usage Limit',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: TextEditingController(),
                      obscureText: false,
                      keyboardType:
                      TextInputType.numberWithOptions(
                          signed: true),
                      decoration: InputDecoration(
                        hintText: 'No limit',
                        hintStyle: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 12),
                        disabledBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedErrorBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        filled: true,
                        fillColor: getCardColor(context),
                      ),
                      style: appFont(context,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Once per',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextFormField(
                      controller: TextEditingController(),
                      obscureText: false,
                      keyboardType:
                      TextInputType.numberWithOptions(
                          signed: true),
                      decoration: InputDecoration(
                        hintText: 'Select',
                        hintStyle: appFont(context,
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                            color: Colors.grey),
                        contentPadding:
                        EdgeInsets.symmetric(
                            horizontal: 12),
                        disabledBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: darkGrey,
                            width: 0.6,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: primaryColor,
                            width: 1,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        focusedErrorBorder:
                        OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red,
                            width: 0.3,
                          ),
                          borderRadius:
                          BorderRadius.circular(6),
                        ),
                        filled: true,
                        fillColor: getCardColor(context),
                      ),
                      style: appFont(context,
                        fontSize: 16,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Services Filter',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10,bottom: 5),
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
                            value: "Service 1",
                            child: Text("Service 1"),
                          ),
                          DropdownMenuItem(
                            value: "Service 2",
                            child: Text("Service 2"),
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
                    SizedBox(height: 20),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Staff Filter',
                        style: appFont(context,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      height: 50,
                      padding: EdgeInsets.only(left: 10,bottom: 5),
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
                            value: "Staff 1",
                            child: Text("Staff 1"),
                          ),
                          DropdownMenuItem(
                            value: "Staff 2",
                            child: Text("Staff 2"),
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
                    SizedBox(height: 20),






                  ],
                ),
              ),
            ),
          ),

          Divider(),
          SizedBox(height: 5,),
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
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return DefaultExitSheet();
                          },
                        );
                      },
                      style: TextButton.styleFrom(

                        elevation: 5,

                      ),
                      child: Text('Cancel',style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextButton(
                      onPressed: () async {
                        Navigator.of(context).pop();
                      },
                      style: TextButton.styleFrom(

                          elevation: 5,
                          backgroundColor: primaryColor

                      ),
                      child: Text('Save',style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ),


              ],
            ),
          ),
        ],
      ),
    );
  }
}
