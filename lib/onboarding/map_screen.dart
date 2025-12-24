import 'package:bookinzy/api/auth/logoutApi.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/material.dart';

class MapScreen extends StatefulWidget {
  final String title;

  const MapScreen({super.key, required this.title});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  TextEditingController locationController = TextEditingController();

  bool checkboxValue = true;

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
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  widget.title,
                  style: TextStyle(fontFamily: "ReadexPro",
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: getTextColor(context)),
                ),
              ),
              Spacer(),
              GestureDetector(
                onTap: () {
                  logout(context);
                },
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Logout',
                    style: TextStyle(fontFamily: "ReadexPro",
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: primaryColor),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                  flex: 5,
                  child: Divider(
                    color: primaryColor,
                    thickness: 2,
                  )),
              Expanded(flex: 4, child: Divider()),
            ],
          ),
          Expanded(
            child: Center(
              child: Text(
                "Map selection is temporarily unavailable. Please update map_location_picker configuration.",
                textAlign: TextAlign.center,
                style: TextStyle(fontFamily: "ReadexPro",fontSize: 16),
              ),
            ),
          ),
          // TODO: Update MapLocationPicker to work with new version
          // The map_location_picker library API has changed significantly
          // Need to implement with new configuration format
        ],
      ),
      );
  }
}
