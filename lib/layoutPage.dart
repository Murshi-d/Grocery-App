import 'package:empapp/styles/colorsStyle.dart';
import 'package:empapp/screens/productDetails.dart';
import 'package:empapp/screens/home_page.dart';
import 'package:empapp/screens/product_page.dart';
import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:uicons/uicons.dart';
import 'screens/CategoryPage.dart';
import 'screens/delivery_tracking.dart';
import 'screens/favorite _page.dart';
import 'widgets/product_card.dart';
import 'widgets/g_bottomNavigationBar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LayoutPage());
  }
}

class LayoutPage extends StatefulWidget {
  const LayoutPage({super.key});

  @override
  _LayoutPageState createState() => _LayoutPageState();
}

class _LayoutPageState extends State<LayoutPage> {
  final List<Widget> _screens = [
    HomeScreen(),
    catogory(),
    favorite_page(),
    DeliveryTrackingScreen(),
  ];

  int _selectedIndex = 0;
  DateTime? lastPressed;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_selectedIndex != 0) {
          // If not on the home page, navigate to it
          setState(() {
            _selectedIndex = 0;
          });
          return false; // Prevent app from closing
        } else {
          // If already on the home page, require double press to exit
          final now = DateTime.now();
          if (lastPressed == null ||
              now.difference(lastPressed!) > Duration(seconds: 2)) {
            lastPressed = now;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                margin: EdgeInsets.all(10),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                behavior: SnackBarBehavior.floating,
                content: Text(
                  "Press again to exit",
                  style: GTextStyle.bodyMedium.copyWith(
                    letterSpacing: 2,
                    color: primaryColor,
                  ),
                ),
              ),
            );
            return false;
          }
          return true; // Exit app
        }
      },
      child: Scaffold(
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            _screens[_selectedIndex],
            if (_selectedIndex != 3) // Hide bottom navigation when index is 3
              GBottomNavigationBar(
                elevation: 30,
                currentIndex: _selectedIndex,
                backgroundColor: Colors.white,
                selectedColor: Color(0xFFDDF3DD),
                items: [
                  BottomNavigationBarItem(
                    icon: PhosphorIcon(PhosphorIconsRegular.house),
                    backgroundColor: primaryColor,
                    activeIcon: PhosphorIcon(PhosphorIconsFill.house),
                  ),
                  const BottomNavigationBarItem(
                    icon: PhosphorIcon(PhosphorIconsRegular.listBullets),
                    activeIcon: PhosphorIcon(
                      PhosphorIconsBold.listBullets,
                      duotoneSecondaryOpacity: 0.8,
                    ),
                  ),
                  const BottomNavigationBarItem(
                    icon: PhosphorIcon(PhosphorIconsRegular.heart),
                    activeIcon: PhosphorIcon(
                      PhosphorIconsFill.heart,
                      duotoneSecondaryOpacity: 0.8,
                    ),
                  ),
                  const BottomNavigationBarItem(
                    icon: PhosphorIcon(PhosphorIconsRegular.truck),
                    activeIcon: PhosphorIcon(
                      PhosphorIconsFill.truck,
                      duotoneSecondaryOpacity: 0.8,
                    ),
                  ),
                ],
                onTap: _onItemTapped,
              ),
          ],
        ),
      ),
    );
  }
}
