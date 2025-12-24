import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/models/category_model.dart';
import 'package:bookinzy/models/service_model.dart';
import 'package:bookinzy/setupguide/new_service/new_single_service.dart';
import 'package:bookinzy/widgets/swipeable_button_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class SlideableServiceItem extends StatefulWidget {


   ServiceModel service;
   ServiceCategoryModel category;
   VoidCallback getServices;
   SlideableServiceItem({super.key, required this.service, required this.category, required this.getServices});

  @override
  State<SlideableServiceItem> createState() => _SlideableServiceItemState();
}

class _SlideableServiceItemState extends State<SlideableServiceItem> {
  @override
  Widget build(BuildContext context) {
    return Slidable(
      // Specify a key if the Slidable is dismissible.
      key: const ValueKey(0),

      // The start action pane is the one at the left or the top side.
      startActionPane: ActionPane(
        // A motion is a widget used to control how the pane animates.
        motion: const ScrollMotion(),

        // A pane can dismiss the Slidable.
        dismissible: null,
        extentRatio: 0.95,
        // All actions are defined in the children parameter.
        children:  [
          // A SlidableAction can have an icon and/or a label.
          SizedBox(width: 10,),
          SizedBox(
            height: 55,
            width: 60,
            child: SlidableAction(
              onPressed: (c){
                showModalBottomSheet(
                  context: context,
                  builder: (context) {
                    return SwipeableButtonSheet();
                  },
                );
              },
              backgroundColor: Color(0xFFFE4A49),
              foregroundColor: Colors.white,
              icon: Icons.delete,

              spacing: 2,
              padding: EdgeInsets.zero,
              borderRadius: BorderRadius.circular(10),
              label: 'Delete',
            ),
          ),
          SizedBox(width: 10,),
          SizedBox(
            height: 55,
            width: 60,
            child: SlidableAction(
              onPressed: (c) async {
                bool? cc = await Navigator.of(context).push(CupertinoPageRoute(
                    builder: (context) => NewSingleServiceScreen(isNew:false,cat: widget.category,service:widget.service)));
                if(cc==true){
                  widget.getServices();
                }
              },
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              borderRadius: BorderRadius.circular(10),
              spacing: 2,
              padding: EdgeInsets.zero,
              icon: Icons.edit,
              label: 'Edit',
            ),
          ),
          SizedBox(width: 10,),
          SizedBox(
            height: 55,
            width: 60,
            child: SlidableAction(
              onPressed: (c){},
              backgroundColor: primaryColor,
              spacing: 2,
              padding: EdgeInsets.zero,
              foregroundColor: Colors.white,
              borderRadius: BorderRadius.circular(10),
              icon: Icons.hide_image,
              label: 'Hide',
            ),
          ),
          SizedBox(width: 10,),
          SizedBox(
            height: 55,
            width: 60,
            child: SlidableAction(
              onPressed: (c){},
              backgroundColor: primaryColor,
              spacing: 2,
              padding: EdgeInsets.zero,
              foregroundColor: Colors.white,
              borderRadius: BorderRadius.circular(10),
              icon: Icons.share,
              label: 'Share',
            ),
          ),

        ],
      ),

      // The end action pane is the one at the right or the bottom side.
      endActionPane:  ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            // An action can be bigger than the others.
            flex: 2,
            onPressed: (c){},
            backgroundColor: Color(0xFF7BC043),
            foregroundColor: Colors.white,
            icon: Icons.archive,
            label: 'Archive',
          ),
          SlidableAction(
            onPressed: (c){},
            backgroundColor: Color(0xFF0392CF),
            foregroundColor: Colors.white,
            icon: Icons.save,
            label: 'Save',
          ),
        ],
      ),

      // The child of the Slidable is what the user sees when the
      // component is not dragged.
      child: Container(
        padding: EdgeInsets.only(top: 20,left: 20,right: 20,bottom: 10),
        margin: EdgeInsets.only(left: 1,right: 1),
        decoration: BoxDecoration(

          // borderRadius: BorderRadius.all(Radius.circular(6)),
            border: Border(
              left: BorderSide(color: primaryColor,width: 5),
              right: BorderSide(color: Colors.black12,width: 1),
              top: BorderSide(color: Colors.black12,width: 1),
              bottom: BorderSide(color: Colors.black12,width: 1),
            )

        ),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width/2,
                        child: Text(

                          widget.service.name??"",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontFamily: "ReadexPro",
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textDarkBlue),
                        ),
                      ),
                      Text(

                        getDurationText(Duration(minutes: int.parse(widget.service.duration?.toString()??"0"))),
                        style: TextStyle(fontFamily: "ReadexPro",
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: textDarkBlue),
                      ),
                      SizedBox(height: 10,),
                    ],
                  ),
                ),
                SizedBox(width: 8,),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(

                      'SAR ${double.tryParse(widget.service.price??"0")?.toInt()}',
                      style: TextStyle(fontFamily: "ReadexPro",
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: textDarkBlue),
                    ),
                    SizedBox(height: 10,),
                    Row(
                      children: [
                        Column(
                          children: [
                            Icon(Icons.av_timer,size: 15,color: Colors.black45,),
                            Text("2",style: TextStyle(fontSize: 10),)
                          ],
                        ),
                        SizedBox(width: 3,),
                        Column(
                          children: [
                            Icon(Icons.people,size: 15,color: Colors.black45,),
                            Text("4",style: TextStyle(fontSize: 10),)
                          ],
                        ),
                        SizedBox(width: 3,),
                        Column(
                          children: [
                            Icon(Icons.location_city,size: 15,color: Colors.black45,),
                            Text("6",style: TextStyle(fontSize: 10),)
                          ],
                        ),
                        SizedBox(width: 3,),
                        Column(
                          children: [
                            Icon(Icons.money,size: 15,color: Colors.black45,),
                            Text("70",style: TextStyle(fontSize: 10),)
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
