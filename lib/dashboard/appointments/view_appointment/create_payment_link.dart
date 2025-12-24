import 'package:bookinzy/config/app_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


class CreatePaymentLink extends StatefulWidget {
  const CreatePaymentLink({super.key});

  @override
  _CreatePaymentLinkState createState() => _CreatePaymentLinkState();
}

class _CreatePaymentLinkState extends State<CreatePaymentLink> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  final int _currentIndex = 0;

  bool checkboxValue = false;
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
      backgroundColor: Colors.grey,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: SizedBox.expand(
                child: Container(
                  color: getCardColor(context),
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 30,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: Text(

                              "createPaymentLink".tr(args: ["43434"]),
                              style: appFont(context,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: getTextColor(context)),
                            ),
                          ),
                          GestureDetector(
                            onTap: (){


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
                        ],
                      ),


                      SizedBox(
                        height: 10,
                      ),


                      Divider(),

                      SizedBox(
                        height: 30,
                      ),
                      Text(

                        "createPaymentLink".tr(args: ["43434"]),
                        style: appFont(context,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: getTextColor(context)),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        children: [
                          Expanded(
                            flex:3,
                            child:   Container(
                              height: 50,
                              padding: EdgeInsets.only(left: 10),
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
                                    value: "Credit Card",
                                    child: Text("Credit Card"),
                                  )
                                ],
                                isExpanded: true,
                                value: "Credit Card",
                                underline: SizedBox.shrink(),
                                style: appFont(context,
                                    fontSize: 16,
                                    fontWeight: FontWeight.normal,
                                    color: getTextColor(context)),
                                onChanged: (String? value) {},
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            flex: 2,
                            child: TextButton(
                              onPressed: () async {
                              },
                              style: TextButton.styleFrom(

                                  elevation: 5,
                                  backgroundColor: primaryColor

                              ),
                              child: Text('createLinkButton'.tr(),style: TextStyle(fontSize: 16,color: getCardColor(context))),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 15,),
                      Container(

                        padding: EdgeInsets.symmetric(vertical: 8,horizontal: 12),
                        decoration: BoxDecoration(
                            color: Colors.grey.shade200
                        ),
                        child: Center(child:
                        Text("https://checkout.stripe.com/c/pay/cs_live_a1IJikGSrfqJbs89naow3beKtD6pCgdgVjdVl23V3W78HqsOnkwe4M98hu#fidkdWxOYHwnPyd1blppbHNgWjA0TE",style: TextStyle(fontSize: 16,color: Colors.black54),)),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () async {
                          },
                          style: TextButton.styleFrom(

                              elevation: 5,
                              backgroundColor: Colors.black38

                          ),
                          child: Text('copyLinkButton'.tr(),style: TextStyle(fontSize: 18,color: getCardColor(context))),
                        ),
                      ),
                      SizedBox(height: 5,),

                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}
