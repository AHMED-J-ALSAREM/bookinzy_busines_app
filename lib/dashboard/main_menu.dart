import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/dashboard/calender/main_menu_calender.dart';
import 'package:bookinzy/dashboard/more/clients/bookings.dart';
import 'package:bookinzy/dashboard/more/clients/clients.dart';
import 'package:bookinzy/dashboard/more/main_menu_more.dart';
import 'package:bookinzy/dashboard/notifications/main_menu_notifications.dart';
import 'package:flutter/material.dart';

class MainMenu extends StatefulWidget {
  const MainMenu({super.key});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  int selectedPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: getBackgroundColor(context),
      bottomNavigationBar: NavigationBar(
        height: 55,
        destinations: [
          NavigationDestination(
            icon: Icon(
              Icons.calendar_today_outlined,
              color: selectedPage == 0 ? primaryColor : getIconColor(context),
            ),
            label: "",
          ),
          NavigationDestination(
            icon: Icon(
              Icons.local_offer_outlined,
              color: selectedPage == 1 ? primaryColor : getIconColor(context),
            ),
            label: "",
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person,
              color: selectedPage == 2 ? primaryColor : getIconColor(context),
            ),
            label: "",
          ),
          NavigationDestination(
            icon: Icon(
              Icons.notifications_none,
              color: selectedPage == 3 ? primaryColor : getIconColor(context),
            ),
            label: "",
          ),
          NavigationDestination(
            icon: Icon(
              Icons.menu,
              color: selectedPage == 4 ? primaryColor : getIconColor(context),
            ),
            label: "",
          ),
        ],
        backgroundColor: getCardColor(context),
        indicatorColor: primaryColor.withOpacity(0.1),
        surfaceTintColor: Colors.transparent,
        elevation: 10,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        selectedIndex: selectedPage,
        onDestinationSelected: (sel) {
          setState(() {
            selectedPage = sel;
          });
        },
      ),
      body: [
        MainMenuCalender(),
        BookingsMore(),
        ClientsMore(),
        MainMenuNotifications(),
        MainMenuMore(),
      ][selectedPage],
    );
  }
}
