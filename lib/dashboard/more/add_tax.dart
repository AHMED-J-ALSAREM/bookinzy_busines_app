import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/default_exit_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class AddTaxes extends StatefulWidget {
  const AddTaxes({super.key});

  @override
  State<AddTaxes> createState() => _AddTaxesState();
}

class _AddTaxesState extends State<AddTaxes> {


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
                      'New Tax',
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
                        'Name',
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
                        hintText: 'Turki Salman',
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
                        'Amount',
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
                              hintText: '150.00',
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
                              items: ["RS", "SAR"]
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


                    SizedBox(height: 20,),
                    Align(
                      alignment: AlignmentDirectional(-1.00, 0.00),
                      child:  Text(
                        'Location Filter',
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
                            value: "Location 1",
                            child: Text("Location 1"),
                          ),
                          DropdownMenuItem(
                            value: "Location 2",
                            child: Text("Location 2"),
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

                    Row(
                      children: [
                        Switch(
                            value: true,
                            onChanged: (val) {

                            }),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Text(
                            'Incorporate Tax into the Service Price',
                            style: appFont(context,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                            textAlign: TextAlign.start,
                          ),
                        )
                      ],
                    ),


                    SizedBox(height: 20),

                    Row(
                      children: [
                        Switch(
                            value: true,
                            onChanged: (val) {

                            }),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Text(
                            'Enabled',
                            style: appFont(context,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                            textAlign: TextAlign.start,
                          ),
                        )
                      ],
                    ),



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
