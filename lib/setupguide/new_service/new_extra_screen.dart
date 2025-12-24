import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/service_extra_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NewExtraScreen extends StatefulWidget {
  const NewExtraScreen({super.key});

  @override
  State<NewExtraScreen> createState() => _NewExtraScreenState();
}

class _NewExtraScreenState extends State<NewExtraScreen> {



  TextEditingController serviceNameController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _minQuantityController = TextEditingController();
  final TextEditingController _maxQuantityController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  bool _hideDuration=false;
  bool _hidePrice=false;



  final List<String> _categories = ["Hair", "Shave", "Massage"];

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

  String? _selectedCategory;
  Duration? _selectedDuration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 10,
            ),
            Stack(
              children: [
                Align(
                  alignment: AlignmentDirectional(-1.00, 0.00),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Text(
                      'Add a new extra',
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
              height: 10,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [

                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Service Extra Name",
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
                        child: TextFormField(
                          controller: serviceNameController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Enter your service extra name...',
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
                      SizedBox(
                        height: 30,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Category",
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textDarkBlue),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                     /* Container(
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
                          items: _categories
                              .map((e) => DropdownMenuItem(
                            child: Text(e),
                            value: e,
                          ))
                              .toList(),
                          isExpanded: true,
                          hint: Text("choose".tr()),
                          value: _selectedCategory,
                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: textDarkBlue),
                          onChanged: (String? value) {
                            setState(() {
                              _selectedCategory = value;
                            });
                          },
                        ),
                      ),*/

                      SizedBox(
                        height: 50,
                        child: TextFormField(
                          controller: categoryController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'Enter extra category name...',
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
                      SizedBox(
                        height: 30,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Price",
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
                        child: TextFormField(
                          controller: _priceController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: '0.00',

                            labelStyle: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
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
                              color: textDarkBlue),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Switch(
                              value: _hidePrice,
                              onChanged: (val) {
                                setState(() {
                                  _hidePrice = val;
                                });
                              }),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Hide Price in Booking Panel',
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: textDarkBlue),
                            textAlign: TextAlign.start,
                          )
                        ],
                      ),

                      SizedBox(
                        height: 20,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Duration",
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
                            borderRadius:
                            BorderRadius.all(Radius.circular(6)),
                            border: Border.all(
                              color: primaryColor,
                              width: 0.6,
                            ),
                            color: Colors.white),
                        child: DropdownButton<Duration>(
                          items: _durations
                              .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(getDurationText(e)),
                          ))
                              .toList(),
                          isExpanded: true,
                          hint: Text("choose".tr()),
                          value: _selectedDuration,
                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: textDarkBlue),
                          onChanged: (Duration? value) {
                            setState(() {
                              _selectedDuration = value;
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),

                      Row(
                        children: [
                          Switch(value: _hideDuration, onChanged: (val) {
                            setState(() {
                              _hideDuration =val;
                            });

                          }),
                          SizedBox(
                            width: 10,
                          ),
                          Text(
                            'Hide Duration in Booking Panel',
                            style: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: textDarkBlue),
                            textAlign: TextAlign.start,
                          )
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),


                      Align(
                        alignment:
                        AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Min. Quantity",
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
                        child: TextFormField(
                          controller: _minQuantityController,
                          obscureText: false,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '0',
                            hintStyle: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12),
                            disabledBorder: OutlineInputBorder(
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
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.red,
                                width: 0.3,
                              ),
                              borderRadius:
                              BorderRadius.circular(6),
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
                      SizedBox(
                        height: 10,
                      ),
                      Align(
                        alignment:
                        AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Max. Quantity",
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
                        child: TextFormField(
                          controller: _maxQuantityController,
                          obscureText: false,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: '1',
                            hintStyle: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12),
                            disabledBorder: OutlineInputBorder(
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
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.red,
                                width: 0.3,
                              ),
                              borderRadius:
                              BorderRadius.circular(6),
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
                      SizedBox(
                        height: 10,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Note",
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
                        child: TextFormField(
                          controller: _notesController,
                          obscureText: false,
                          maxLines: 5,
                          maxLength: 1000,
                          decoration: InputDecoration(
                            hintText: 'Add a short note...',
                            hintStyle: TextStyle(fontFamily: "ReadexPro",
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
                            fillColor: Colors.white,
                          ),
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),

            Divider(height: 1),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  if(serviceNameController.text.isEmpty){
                    Fluttertoast.showToast(msg: "Service Extra Name is Required");
                    return;
                  }
                  if(_priceController.text.isEmpty){
                    Fluttertoast.showToast(msg: "Price is Required");
                    return;
                  }
                  if(_minQuantityController.text.isEmpty){
                    Fluttertoast.showToast(msg: "Minimum Quantity is Required");
                    return;
                  }
                  if(_maxQuantityController.text.isEmpty){
                    Fluttertoast.showToast(msg: "Maximum Quantity is Required");
                    return;
                  }
                  if(_selectedDuration==null){
                    Fluttertoast.showToast(msg: "Duration is Required");
                    return;
                  }
                 /* if(_selectedCategory==null){
                    Fluttertoast.showToast(msg: "Category is Required");
                    return;
                  }*/
                  ServiceExtraModel serviceExtra = ServiceExtraModel(
                      name: serviceNameController.text,
                    price: _priceController.text,
                    minQuantity: int.tryParse(_minQuantityController.text)??0,
                    maxQuantity: int.tryParse(_maxQuantityController.text)??1,
                    duration: _selectedDuration!.inMinutes,
                    categoryId: 1,
                    hideDuration: _hideDuration?1:0,
                    hidePrice: _hidePrice?1:0,
                    notes: _notesController.text,
                    isActive: 1,
                  );


                  Navigator.of(context).pop(serviceExtra);
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child: Text('Save Extra', style: TextStyle(fontSize: 18,color:Colors.white)),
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

/*

String getDurationText(Duration duration) {
  int days = duration.inDays;
  int hours = duration.inHours % 24;
  int minutes = duration.inMinutes % 60;

  String formattedDuration = '';

  if (days > 0) {
    if (days % 7 == 0) {
      formattedDuration += '${(days / 7).toInt()} w ';
    } else {
      formattedDuration += '$days d ';
    }
  }
  if (hours > 0) {
    formattedDuration += '$hours h ';
  }
  if (minutes > 0) {
    formattedDuration += '$minutes min';
  }
  if (formattedDuration.isEmpty) {
    return '0';
  }
  return formattedDuration;
}
*/
