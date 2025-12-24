import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/clients/add_clients.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';


class ClientReviews extends StatefulWidget {
  const ClientReviews({super.key});

  @override
  _ClientReviewsState createState() => _ClientReviewsState();
}

class _ClientReviewsState extends State<ClientReviews> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  int _currentIndex=0;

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

    double w = MediaQuery.of(context).size.width;
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: getBackgroundColor(context),
      floatingActionButton:
      SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>AddClientScreen()));

            /* showCupertinoModalPopup(
              context: context,
              builder: (context) {
                return CupertinoActionSheet(
                  actions: <Widget>[
                    CupertinoActionSheetAction(
                      child: Text('Add new Service',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: ()  {
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewSingleServiceScreen()));


                      },
                    ),
                    CupertinoActionSheetAction(
                      child: Text('Add new Category',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
                      onPressed: () {
                        // Handle option 2
                        Navigator.pop(context);
                        Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>NewCategoryScreen()));

                      },
                    ),
                  ],
                  cancelButton: CupertinoActionSheetAction(
                    child: Text('Close',style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
                    isDefaultAction: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            );*/

          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("add".tr(),style: TextStyle(fontSize: 18)),
              SizedBox(width: 5,),
              Icon(Icons.add,size: 30,)
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(
                  height: 40,
                ),
                Stack(
                  children: [
                    Align(
                      alignment: const AlignmentDirectional(-1.00, 0.00),
                      child: GestureDetector(
                        onTap: (){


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
                        onTap: (){
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 50),
                          child: Text(
                            'Clients Reviews',
                            style: appFont(context,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: getTextColor(context)),
                          ),
                        ),
                      ),
                    ),
                    Align(
                      alignment: const AlignmentDirectional(1.00, 0.00),
                      child: GestureDetector(
                        onTap: (){

                          showDownloadSheet();

                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Container(
                            child: Image.asset(
                              "assets/images/ellipsis.png",
                              height: 22,
                              width: 22,
                              color: black,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(),
                const SizedBox(height: 10,),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [


                          Align(
                            alignment: AlignmentDirectional(-1.00, 0.00),
                            child: Text(

                              'View, filter and export reviews made by your clients\'',
                              style: appFont(context,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: getTextColor(context)),
                            ),
                          ),


                          const SizedBox(height: 10,),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 0;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 0
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 0
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "All",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 0
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "1823",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 0
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 2;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 2
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 2
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "Today",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 2
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "34",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 2
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 3;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 3
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 3
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "Tomorrow",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 3
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "34",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 3
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 4;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 4
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 4
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "Yesterday",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 4
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "34",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 4
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 5;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 5
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 5
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "This Month",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 5
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "654",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 5
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _currentIndex = 6;
                                      });
                                    },
                                    child: Container(
                                      width: MediaQuery.of(context).size.width/5,
                                      decoration: BoxDecoration(
                                          color: _currentIndex == 6
                                              ? primaryColor
                                              : Colors.transparent,
                                          borderRadius: const BorderRadius.only(

                                          ),
                                          border: Border.all(
                                              color: _currentIndex == 6
                                                  ? primaryColor
                                                  : getDividerColor(context),
                                              width: 1,
                                              strokeAlign: BorderSide.strokeAlignInside)),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 2, vertical: 8),
                                      child: Center(
                                        child: Column(
                                          children: [
                                            Text(
                                              "This Year",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 6
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                            const Divider(),
                                            Text(
                                              "6543",
                                              textAlign: TextAlign.center,
                                              style: TextStyle(
                                                  color: _currentIndex == 6
                                                      ? getCardColor(context)
                                                      : primaryColor,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 15,),

                          Row(

                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 50,
                                  child: TextFormField(
                                    controller: searchController,
                                    obscureText: false,
                                    decoration: InputDecoration(

                                      hintText: 'Search by name, email or phone',

                                      hintStyle: appFont(context,
                                          fontSize: 14,
                                          fontWeight: FontWeight.normal,
                                          color: Colors.grey
                                      ),
                                      prefixIcon: Icon(Icons.search, color: getIconColor(context),),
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
                              ),
                              SizedBox(width: 10,),
                              GestureDetector(
                                onTap: (){
                                  showSortSheet();
                                },
                                child: Container(
                                  height:50,
                                  width:50,
                                  decoration: BoxDecoration(
                                    border:Border.all(
                                        color: darkGrey,
                                        width: 0.6,strokeAlign: BorderSide.strokeAlignInside,style: BorderStyle.solid

                                    ),
                                    borderRadius:  BorderRadius.circular(6),
                                    color: getCardColor(context),
                                  ),
                                  child: Center(
                                    child: Icon(Icons.filter_list_rounded),
                                  ),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Wrap(
                              spacing:8,
                              runSpacing:5,
                              children:[
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:25,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("All"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:15,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("5 Stars"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:15,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("4 Stars"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:15,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("3 Stars"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:15,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("2 Stars"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:15,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(20)
                                  ),
                                  child:Text("1 Stars"),

                                ),
                                Container(
                                  padding:EdgeInsets.symmetric(horizontal:10,vertical:1),
                                  decoration:BoxDecoration(
                                      border: Border.fromBorderSide(BorderSide(width: 0.5,color:Colors.black54)),
                                      borderRadius:BorderRadius.circular(2),
                                      color:Colors.grey
                                  ),
                                  child:Text("Reset All",style:(TextStyle(color:getCardColor(context)))),

                                ),
                              ]
                          ),
                          Divider(),
                          SizedBox(
                            height: 10,
                          ),

                          Container(
                            color: getCardColor(context),
                            padding: EdgeInsets.all(5),
                            child: Row(
                              children: [

                                Text("{customer_name}"),
                                SizedBox(
                                  width: 5,
                                ),
                                Spacer(),
                                Text(
                                  "Created at: 20/9/2023",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Align(
                                  alignment: const AlignmentDirectional(1.00, 0.00),
                                  child: GestureDetector(
                                    onTap: (){

                                      showDownloadSheet();

                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Container(
                                        child: Image.asset(
                                          "assets/images/ellipsis.png",
                                          height: 15,
                                          width: 15,
                                          color: black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(5.0),
                            decoration: BoxDecoration(
                              color: getCardColor(context),
                              border:Border.all(width: 0.5,color: Colors.grey),

                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Text(
                                        "Fantastic",
                                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                      ),
                                    ),
                                    Spacer(),
                                    SizedBox(
                                      width: w/2.5,
                                      child:  Text("Booking ID: 89437",style: TextStyle( fontSize: 12),),

                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    RatingBar.builder(
                                      initialRating: 3,
                                      minRating: 1,
                                      direction: Axis.horizontal,
                                      allowHalfRating: false,
                                      itemCount: 5,itemSize: 30,
                                      itemPadding: EdgeInsets.symmetric(horizontal: 0.0),
                                      itemBuilder: (context, _) => Icon(
                                        Icons.star,
                                        size: 12,
                                        color: Colors.amber,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                    Spacer(),

                                    SizedBox(
                                      width: w/2.5,
                                      child:  Text("Booking Date: 25-09-2023",style: TextStyle( fontSize: 12)),
                                    ),
                                  ],
                                ),


                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Text("{Staff_Name} {Service_Name}",style: TextStyle( fontSize: 12)),
                                    ),
                                    Spacer(),
                                    SizedBox(
                                      width: w/2.5,
                                      child:  Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/icons/status/approved.png",
                                            height: 17,
                                            width: 17,
                                          ),
                                          Text( " {Booking status}",style: TextStyle( fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15,
                          ),
                          Container(
                            color: getCardColor(context),
                            padding: EdgeInsets.all(5),
                            child: Row(
                              children: [

                                Text("{customer_name}"),
                                SizedBox(
                                  width: 5,
                                ),
                                Spacer(),
                                Text(
                                  "Created at: 20/9/2023",
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Align(
                                  alignment: const AlignmentDirectional(1.00, 0.00),
                                  child: GestureDetector(
                                    onTap: (){

                                      showDownloadSheet();

                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Container(
                                        child: Image.asset(
                                          "assets/images/ellipsis.png",
                                          height: 15,
                                          width: 15,
                                          color: black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(5.0),
                            decoration: BoxDecoration(
                              color: getCardColor(context),
                              border:Border.all(width: 0.5,color: Colors.grey),

                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(5.0),
                                        child: Text(
                                          "Bad Service, no responses",
                                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: w/2.5,
                                      child:  Text("Booking ID: 89437",style: TextStyle( fontSize: 12),),

                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    RatingBar.builder(
                                      initialRating: 3,
                                      minRating: 1,
                                      direction: Axis.horizontal,
                                      allowHalfRating: false,
                                      itemCount: 5,itemSize: 30,
                                      itemPadding: EdgeInsets.symmetric(horizontal: 0.0),
                                      itemBuilder: (context, _) => Icon(
                                        Icons.star,
                                        size: 12,
                                        color: Colors.amber,
                                      ),
                                      onRatingUpdate: (rating) {
                                        print(rating);
                                      },
                                    ),
                                    Spacer(),

                                    SizedBox(
                                      width: w/2.5,
                                      child:  Text("Booking Date: 25-09-2023",style: TextStyle( fontSize: 12)),
                                    ),
                                  ],
                                ),


                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(5.0),
                                      child: Text("{Staff_Name} {Service_Name}",style: TextStyle( fontSize: 12)),
                                    ),
                                    Spacer(),
                                    SizedBox(
                                      width: w/2.5,
                                      child:  Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/icons/status/cancelled.png",
                                            height: 12,
                                            width: 12,
                                          ),
                                          Text( " {Booking status}",style: TextStyle( fontSize: 12)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10,),

              ],
            ),
          ),
          Container(
              color: getCardColor(context),
              child: Divider(height: 2,)),
        ],
      ),
    );
  }

  void showDownloadSheet(){
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text('View',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Edit Review',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Add Note',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Delete',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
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
            child: Text('Close',style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }
  void showSortSheet(){
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: SizedBox(
                  height: 70,
                  child: Center(child: Text('SORT BY',style: TextStyle(color: primaryColor,fontSize: 18,fontWeight: FontWeight.w700),))),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('ID',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 1
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Customer Name',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Phone',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Last Appointment',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Gender',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
              onPressed: () {
                // Handle option 2
                Navigator.pop(context);
              },
            ),
            CupertinoActionSheetAction(
              child: Text('Date of Birth',style: TextStyle(color: getTextColor(context),fontSize: 16,fontWeight: FontWeight.w600),),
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
            child: Text('Close',style: TextStyle(color: getTextColor(context),fontSize: 18,fontWeight: FontWeight.w600),),
          ),
        );
      },
    );
  }
}
