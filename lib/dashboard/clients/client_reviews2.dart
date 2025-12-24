import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/widgets/back_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class ClientReviewsRatings extends StatefulWidget {
  const ClientReviewsRatings({super.key});

  @override
  _ClientReviewsRatingsState createState() => _ClientReviewsRatingsState();
}

class _ClientReviewsRatingsState extends State<ClientReviewsRatings> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();
  TextEditingController websiteController = TextEditingController();

  final int _currentIndex=0;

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
     /* floatingActionButton:
      SizedBox(
        width: 100,
        child: TextButton(
          onPressed: () {
            Navigator.of(context).push(CupertinoPageRoute(builder: (context)=>AddClientScreen()));

            *//* showCupertinoModalPopup(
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
            );*//*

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
      ),*/
      body: Column(
        children: [
          const SizedBox(
            height: 40,
          ),
          Stack(
            children: [
              BackGoButton(context: context),
              Align(
                alignment: const AlignmentDirectional(-1.00, 0.00),
                child: GestureDetector(
                  onTap: (){
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 50),
                    child: Text(
                      'Reviews',
                      style: appFont(context,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: getTextColor(context)),
                    ),
                  ),
                ),
              ),
              /* Align(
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
                    ),*/
            ],
          ),
          const Divider(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  const SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ratings',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Text(
                              '4.2',
                              style: TextStyle(fontSize: 18),
                            ),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star, color: Colors.orange),
                            Icon(Icons.star_half, color: Colors.orange),
                            SizedBox(width: 4),
                            Text('(385 Reviews)',
                              style: TextStyle(fontSize: 14),),
                          ],
                        ),

                        SizedBox(height: 16),
                        // Filter rating bar
                        Text(
                          'Filter rating',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        // Ratings filter checkboxes with bars
                        Column(
                          children: [
                            ratingBar(5, 157),
                            ratingBar(4, 43),
                            ratingBar(3, 33),
                            ratingBar(2, 4),
                            ratingBar(1, 2),
                          ],
                        ),
                        SizedBox(height: 16),
                        // Sort options
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            sortButton('Latest', true),
                            sortButton('Best', false),
                            sortButton('Worst', false),
                          ],
                        ),
                        SizedBox(height: 16),
                        // Reviews list
                        ListView(
                          shrinkWrap: true,
                          children: [
                            reviewCard('Sara A', 'Last Thursday, 11/03/2024, at 12:00pm',
                                'Amazing service !! Detailed and professional, thank you very much', 4.0),
                            reviewCard('Sara A', 'Last Thursday, 11/03/2024, at 12:00pm',
                                'Amazing service !! Detailed and professional, thank you very much', 4.0),
                            // Add more reviews here
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),

                ],
              ),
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

  // Helper widget for rating bars with checkboxes
  Widget ratingBar(int rating, int count) {
    return Row(
      children: [
        Checkbox(value: false, onChanged: (value) {}),
        Text(rating.toString()),
        SizedBox(width: 8),
        Expanded(
          child: LinearProgressIndicator(
            value: count / 157.0, // Use the count for calculation
            backgroundColor: Colors.grey[300],
            color: Colors.black,
          ),
        ),
        SizedBox(width: 8),
        Text(count.toString()),
      ],
    );
  }

  // Helper widget for sorting buttons
  Widget sortButton(String text, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          foregroundColor: isSelected ? getCardColor(context) : Colors.black, backgroundColor: isSelected ? Colors.black : getCardColor(context),
          side: BorderSide(color: Colors.black),
        ),
        child: Text(text),
      ),
    );
  }

  // Helper widget for individual review card
  Widget reviewCard(String name, String date, String review, double rating) {
    return Card(
      elevation: 2,
      color: getCardColor(context),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage('assets/avatar_placeholder.png'),
                ),
                SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(date,
                        style: TextStyle(fontSize: 10),),
                  ],
                ),
              ],
            ),
            SizedBox(height: 8),
            Row(
              children: List.generate(
                5,
                    (index) => Icon(
                  index < rating ? Icons.star : Icons.star_border,
                  color: Colors.orange,
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(review),
          ],
        ),
      ),
    );
  }
}
