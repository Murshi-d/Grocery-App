import 'dart:async';

import 'package:auto_size_text/auto_size_text.dart';
import 'package:empapp/styles/colorsStyle.dart';
import 'package:empapp/screens/productDetails.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';

import '../dummy.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         backgroundColor: Colors.grey[200],
//         body: Center(
//           child: AvocadoCard(),
//         ),
//       ),
//     );
//   }
// }

class ProductCard extends StatefulWidget {
  final String name;
  final String weight;
  final dynamic price;
  final String imageUrl;

  ProductCard({
    required this.name,
    required this.weight,
    required this.price,
    required this.imageUrl,
  });

  @override
  _AvocadoCardState createState() => _AvocadoCardState();
}

class _AvocadoCardState extends State<ProductCard> {
  int quantity = 1;
  bool isQuantityVisible = false; // Track visibility of quantity controls
  bool isPlusButtonClicked = false; // Track whether the plus button is clicked
  bool isContainerGrey = false; // Track if the container color should be grey
  Timer? _timer;

  void _startIncrement() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      setState(() {
        quantity++;
      });
    });
  }

  void _startDecrement() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      setState(() {
        if (quantity > 1) {
          quantity--;
        } else {
          // Reset when quantity is 1 and minus is pressed
          isPlusButtonClicked = false;
          isQuantityVisible = false;
          isContainerGrey = false;
          _timer?.cancel();
        }
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 245,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
          bottomLeft: Radius.elliptical(120, 30),
          bottomRight: Radius.elliptical(120, 30),
        ),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black12,
        //     blurRadius: 5,
        //     spreadRadius: 2,
        //   ),
        // ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder:
                      (context) => ProductDetailsPage(
                        imageUrl: widget.imageUrl,
                        name: widget.name,
                        price: widget.price.toStringAsFixed(2),
                        kg: widget.weight,
                      ),
                ), // Replace with your page
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10.0,
                    vertical: 10,
                  ),
                  child: Image(
                    image:
                        widget.imageUrl.startsWith('http') ||
                                widget.imageUrl.startsWith('https')
                            ? NetworkImage(widget.imageUrl)
                            : AssetImage(widget.imageUrl),
                    height: 60,
                  ),
                ),
                SizedBox(height: 5),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AutoSizeText(
                    widget.name,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Text(
                    widget.weight,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Text(
                    '₹${widget.price.toStringAsFixed(2)}',
                    style: GoogleFonts.rubik(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 8),
          ClipPath(
            clipper: TopCurveClipper(),
            child: Container(
              width: double.infinity,
              height: 40,
              decoration: BoxDecoration(
                color:
                    isContainerGrey
                        ? buttonColor // Change to grey when plus button is clicked
                        : Color(
                          0xFFE5E8D1,
                        ).withOpacity(0.5), // Default green color
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18), // Curve at the top
                  topRight: Radius.circular(18), // Curve at the top
                  bottomLeft: Radius.elliptical(120, 30), // Negative for bottom
                  bottomRight: Radius.elliptical(
                    120,
                    30,
                  ), // Negative for bottom
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 3, vertical: 6),
              margin: EdgeInsets.symmetric(horizontal: 5, vertical: 4),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Show Plus Button Initially
                  if (!isPlusButtonClicked)
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isPlusButtonClicked = true; // Hide the plus button
                          isQuantityVisible = true; // Show quantity controls
                          isContainerGrey = true; // Change the container color
                        });
                      },
                      child: Icon(
                        Icons.add_rounded,
                        color: Color(0xFF083534),
                        size: 25,
                      ),
                    ),
                  // Show Quantity Controls After Clicking Plus
                  if (isQuantityVisible)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Minus Button
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              if (quantity > 1) {
                                quantity--;
                              } else {
                                isPlusButtonClicked = false;
                                isQuantityVisible = false;
                                isContainerGrey = false;
                              }
                            });
                          },
                          onLongPressStart: (details) => _startDecrement(),
                          onLongPressEnd: (details) => _stopTimer(),
                          child: Icon(
                            Icons.remove_circle_outline_rounded,
                            color: Color(0xFF0F260A),
                            size: 28,
                          ),
                        ),

                        // Quantity Text
                        Text(
                          '$quantity',
                          style: GoogleFonts.rubik(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        // Plus Button
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          onLongPressStart: (details) => _startIncrement(),
                          onLongPressEnd: (details) => _stopTimer(),
                          child: Icon(
                            Icons.add_circle_outline_rounded,
                            color: Color(0xFF0F260A),
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    double curveHeight = 8;

    // Start from top-left
    path.moveTo(0, 0);
    path.quadraticBezierTo(size.width / 2, curveHeight * 2, size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
