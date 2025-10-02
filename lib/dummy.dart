import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';

import 'clipper_shape/RoundedOutAppBarShape.dart';
import 'styles/colorsStyle.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PaymentScreen(),
    );
  }
}

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              backgroundColor: primaryColor,
              scrolledUnderElevation: 0,
              shape: RoundedOutAppBarShape(),
              title: Text(
                'Payment',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
              centerTitle: true,
              leadingWidth: 78,
              leading: Padding(
                padding: EdgeInsets.symmetric(vertical: 7),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: Icon(
                      UIcons.regularRounded.angle_small_left,
                      color: primaryColor,
                      size: 25,
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              // actionsPadding: EdgeInsets.symmetric(horizontal: 16),
              // actions: [CartButton(CartSize: 40)],
              expandedHeight: 100,
              collapsedHeight: 100,
              toolbarHeight: 60,
              pinned: true,
            ),
          ];
        },
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
          child: ListView(
            children: [
              const Text(
                "Delivery to",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: ListTile(
                  title: Row(
                    children: [
                      Image.asset(
                        'assets/icons/vegetable.png',
                        width: 80,
                        height: 80,
                      ),
                    ],
                  ),
                  subtitle: const Text("Address: (+62) 854-2645-1999\nRoad: 3\nCalifornia\nUSA\nHouse:"),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit_note_outlined, color: Colors.orange), // Changed from text to edit icon
                    onPressed: () {

                    },
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text("Payment method", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: [
                  _buildPaymentIcon("assets/icons/money.png", "Master"),
                  _buildPaymentIcon("assets/icons/g pay.png", "G Pay"),
                  _buildPaymentIcon("assets/icons/visa.png", "Credit"),
                ],
              ),
            ],
          ),
        ),
      ),


      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        color: Colors.white70,
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  contentPadding: EdgeInsets.zero,
                  content: Container(
                    padding: const EdgeInsets.all(50),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle, size: 60, color: Colors.green),
                        const SizedBox(height: 10),
                        const Text(
                          "Order Confirmed",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          "We have received your order.\nYou'll get a confirmation email.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          "hello@musemind.agency",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade200,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                          ),
                          child: const Text("View order details"),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text(
                            "Continue shopping",
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightGreen,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 15),
            minimumSize: const Size(double.infinity, 50),
          ),
          child: const Text(
            "Confirm order  \$142.65",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentIcon(String imagePath, String title) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          radius: 22,
          backgroundImage: AssetImage(imagePath),
        ),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class InsideArcClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.quadraticBezierTo(size.width / 2, size.height - 120, size.width, size.height - 50);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}