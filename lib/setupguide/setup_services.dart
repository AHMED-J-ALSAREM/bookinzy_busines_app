import 'package:bookinzy/api/services/categories/delete_category.dart';
import 'package:bookinzy/api/services/categories/get_categories.dart';
import 'package:bookinzy/api/services/get_services.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/setupguide/new_category.dart';
import 'package:bookinzy/setupguide/new_service/new_single_service.dart';
import 'package:bookinzy/setupguide/setup_gudie_widget.dart';
import 'package:bookinzy/widgets/message_sheet.dart';
import 'package:bookinzy/widgets/slidable_service_item.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:expandable/expandable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SetupServices extends StatefulWidget {
  const SetupServices({super.key});

  @override
  _SetupServicesState createState() => _SetupServicesState();
}

class _SetupServicesState extends State<SetupServices> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  int size = 0;

  List<ServiceCategoryModel>? categories;
  List<ServiceModel>? services;
  Future<void> getServices() async {
    categories = await getCategoriesApi();
    services = await getServiceApi();
    // print(services?.length);
    setState(() {

    });
  }
  @override
  void initState() {
  //  getCategories();
    getServices();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> getCategories() async {
    categories = await getCategoriesApi();
    setState(() {

    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      floatingActionButton: SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
           showAddNewPopup();
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(), style: TextStyle(fontSize: 18,color: Colors.white)),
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
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        child: Icon(
                          Icons.arrow_back,
                          color: getIconColor(context),
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.00, 0.00),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                      padding: EdgeInsets.all(10),
                      child: Text(
                        'Services',
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: getTextColor(context)),
                      ),
                    ),
                  ),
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
                          color: getIconColor(context),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                    flex: 0,
                    child: Divider(
                      color: primaryColor,
                      thickness: 2,
                    )),
                Expanded(flex: 1, child: Divider(color: getDividerColor(context))),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                 /*       ExpandablePanel(
                                     controller: ExpandableController(initialExpanded: true),

                                    theme: ExpandableThemeData(iconColor: Colors.black87,iconSize: 30,iconPadding: const EdgeInsets.all(12.0),collapseIcon: Icons.keyboard_arrow_down,expandIcon: Icons.keyboard_arrow_up),
                                    header: Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(12.0),
                                          child: Text(
                                            'Hair',
                                            style: TextStyle(fontFamily: "ReadexPro",
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                                color: getTextColor(context)),
                                          ),
                                        ),
                                        Spacer(),
                                        GestureDetector(
                                          onTap: () {
                                            showServiceSheet();
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 12.0),
                                            child: Container(
                                              child: Image.asset(
                                                "assets/images/ellipsis.png",
                                                height: 22,
                                                width: 22,
                                                color: getIconColor(context),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    collapsed: SizedBox.shrink(),
                                    expanded: Column(
                                      children: [
                                       // SlideableServiceItem(text: "Hair Cut"),
                                       // SlideableServiceItem(text: "Blow Dry"),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),*/
                        ...?categories?.where((element) => ((element.parentId==null)||(element.parentId==0))).map((e) => getCategoryItem(e,0))
,
                       /* Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                ],
                              ),
                            ),
                          ],
                        ),*/
                        SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 25,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            /* Divider(),
            SizedBox(height: 10,),*/
            /*   Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 0, 20, 20),
              child: TextButton(
                onPressed: () async {
                  Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>AllDoneScreen()));


                },
                style: TextButton.styleFrom(

                  elevation: 5,

                ),
                child: Text('Done',style: TextStyle(fontSize: 18)),
              ),
            ),

            SizedBox(height: 5,),*/
          ],
        ),
      ),
    );
  }

  void showServiceSheet(ServiceCategoryModel cat,bool areServices, bool subCategories){
    print(areServices);
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'Add new Service',
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                Navigator.pop(context);
                bool? cc = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => NewSingleServiceScreen(isNew:true,cat: cat,)));
                if(cc==true){
                  getServices();
                }
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Edit category',
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                Navigator.pop(context);
                bool? ss = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => NewCategoryScreen(category:cat)));
                if(ss==true){
                  getCategories();
                }
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Delete Category',
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                if(subCategories){
                  Navigator.pop(context);
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return  DefaultMessageSheet(message: "This category has some sub-categories.\nPlease remove them first.");
                    },
                  );
                  return;
                }
                if(areServices){
                  Navigator.pop(context);
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return  DefaultMessageSheet(message: "This category has some services connected.\nPlease remove them first.");
                    },
                  );
                  return;
                }
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SwipeableButtonSheet(delete: () async {



                      bool? cc = await deleteCategoryApi(id: cat.id.toString());
                      if(cc==true){

                        getCategories();
                        Navigator.pop(context);
                      }else{
                        showToast(context, "Error");
                        Navigator.pop(context);
                      }
                    },);
                  },
                );


              },
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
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
                'Download PDF',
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
                'Download Excel',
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
                'Download CSV',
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
                'Create share link',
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
                'Manage Service Order',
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
                'Settings',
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
              'Close',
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
  Container getCategoryItem(ServiceCategoryModel cat,double padding){

    double subPadding = padding +5;

   // print(services?.length);
    //return Text("HELLOP",style: TextStyle(color: Colors.red),);
    return Container(
      margin:  EdgeInsets.only(left: subPadding,right: 6,bottom: 8),
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        border: Border.all(color: getDividerColor(context),width: 1.2),
        borderRadius: BorderRadius.circular(10)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExpandablePanel(
            controller: ExpandableController(initialExpanded: true),

            theme: ExpandableThemeData(iconColor: getIconColor(context),iconSize: 25,iconPadding: const EdgeInsets.all(12.0),collapseIcon: Icons.keyboard_arrow_down,expandIcon: Icons.keyboard_arrow_up),
            header: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      cat.name??"No Name",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: textDarkBlue),
                    ),
                  ),
                ),

                GestureDetector(
                  onTap: () {
                     showServiceSheet(cat,services?.where((element) => element.categoryId==cat.id).isNotEmpty??false,categories?.any((el) => el.parentId==cat.id)??false);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12.0),
                    child: Container(
                      child: Image.asset(
                        "assets/images/ellipsis.png",
                        height: 20,
                        width: 20,
                        color: black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            collapsed: SizedBox.shrink(),
            expanded: Column(
              children: [
                ...categories!.where((element) => element.parentId==cat.id).map((e) =>
                    getCategoryItem(e,subPadding),),
                ...?services?.where((element) => element.categoryId==cat.id).map((e) =>
                    SlideableServiceItem(service: e,category: cat, getServices: getServices,)),
              ],
            ),
          )
        ],
      ),
    );
  }

  void showAddNewPopup() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(
                'Add new Service',
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                Navigator.pop(context);
                bool? cc = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => NewSingleServiceScreen(isNew:true)));
                if(cc==true){
                  getServices();
                }
              },
            ),
            CupertinoActionSheetAction(
              child: Text(
                'Add new Category',
                style: TextStyle(
                    color: textDarkBlue,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              onPressed: () async {
                // Handle option 2
                Navigator.pop(context);
                bool? ss = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => NewCategoryScreen()));
                if(ss==true){
                  getCategories();
                }
              },
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            isDefaultAction: true,
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(
              'Close',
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

