import 'package:bookinzy/api/services/categories/add_category.dart';
import 'package:bookinzy/api/services/categories/get_categories.dart';
import 'package:bookinzy/api/services/categories/update_category.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class NewCategoryScreen extends StatefulWidget {
  ServiceCategoryModel? category;

  NewCategoryScreen({super.key,this.category});

  @override
  _NewCategoryScreenState createState() => _NewCategoryScreenState();
}

class _NewCategoryScreenState extends State<NewCategoryScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final TextEditingController _categoryNameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  final String _colorValue = "Primary";

  ServiceCategoryModel? selectedCategory;

  List<ServiceCategoryModel>? categories;

  bool _isLoading = false;

  @override
  void initState() {
    getCategories();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getCategories() async {
    categories = await getCategoriesApi();
    categories?.insert(0, ServiceCategoryModel(name: "Root",tenantId: 0,id: 0,parentId: 0));
    if(widget.category!=null){
      selectedCategory = categories?.where((element) => element.id==widget.category!.parentId).first;
      _categoryNameController.text = widget.category?.name??"";
    }

    setState(() {});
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
            GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
                },
                child: SetupGuideWidget(context: context)),
            SizedBox(
              height: 8,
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
                      color: getIconColor(context),
                      size: 28,
                    ),
                  ),
                ),
              ),
            ),
            Divider(color: getDividerColor(context)),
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
                        height: 20,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          widget.category!=null?"Edit Category":'New Category',
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 30,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Category Name",
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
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
                          controller: _categoryNameController,
                          obscureText: false,
                          decoration: InputDecoration(
                            hintText: 'e.g. Hair Services',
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
                            fillColor: getCardColor(context),
                          ),
                          style: TextStyle(fontFamily: "ReadexPro",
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
                          'Parent Category',
                          style: TextStyle(fontFamily: "ReadexPro",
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
                            color: Colors.white),
                        child: DropdownButton<ServiceCategoryModel>(
                          items: categories
                              ?.map(
                                (e) => DropdownMenuItem(
                                  value: e,
                                  child: Text(e.name ?? ""),
                                ),
                              )
                              .toList(),
                          isExpanded: true,
                          hint: Text("Root"),
                          value: selectedCategory,

                          underline: SizedBox.shrink(),
                          padding: EdgeInsets.only(top: 5),

                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: getTextColor(context)),
                          onChanged: widget.category!=null?null: (ServiceCategoryModel? value) {
                            setState(() {
                              selectedCategory = value;
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                   /*   Text(
                        'See your Calender Settings page under Setup to set how colors are displayed on the calender',
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: Colors.grey.shade500),
                      ),
                      SizedBox(
                        height: 25,
                      ),
                      Align(
                        alignment: AlignmentDirectional(-1.00, 0.00),
                        child: Text(
                          "Category Description",
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: getTextColor(context)),
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),*/
                      /* SizedBox(
                        child: TextFormField(
                          controller: _descriptionController,
                          obscureText: false,
                          maxLines: 5,
                          decoration: InputDecoration(

                            hintText: '',

                            hintStyle: TextStyle(fontFamily: "ReadexPro",
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                                color: Colors.grey
                            ),


                            contentPadding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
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
                          style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                      SizedBox(height: 25,),*/
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Divider(color: getDividerColor(context)),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {

                  if(_isLoading){
                    return;
                  }
                  setState(() {


                    _isLoading = true;
                  });

                  if (_categoryNameController.text.isEmpty) {
                    Fluttertoast.showToast(msg: "Please Enter Category name");
                    setState(() {


                      _isLoading = false;
                    });
                  } else {
                    setState(() {


                      _isLoading = true;
                    });

                    if(widget.category==null){
                      await addCategoryApi(name: _categoryNameController.text,parent:selectedCategory)
                          .then((value) {
                        if (value == true) {
                          Navigator.of(context).pop(true);
                          Fluttertoast.showToast(msg: "Category Added Success");
                        } else {
                          Fluttertoast.showToast(msg: "serverError".tr());
                        }
                      });
                    }else{
                      await updateCategoryApi(name: _categoryNameController.text, id: widget.category!.id!.toString())
                          .then((value) {
                        if (value == true) {
                          Navigator.of(context).pop(true);
                          Fluttertoast.showToast(msg: "Category Update Success");
                        } else {
                          Fluttertoast.showToast(msg: "serverError".tr());
                        }
                      });
                    }


                    setState(() {


                      _isLoading = false;
                    });
                  }
                },
                style: TextButton.styleFrom(
                  elevation: 5,
                ),
                child:_isLoading?SizedBox(
                  height: 25,width: 25,
                  child: CircularProgressIndicator(),): Text('Save',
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
}
