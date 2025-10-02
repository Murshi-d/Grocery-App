import 'dart:async';
import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';
import '../styles/colorsStyle.dart';

class cartProductCard extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String weight;
  final double price;
  final int quantity;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove; // Callback function to remove item

  const cartProductCard({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.weight,
    required this.price,
    required this.quantity,
    required this.onQuantityChanged,
    required this.onRemove, // Initialize onRemove
  }) : super(key: key);

  @override
  State<cartProductCard> createState() => _CartProductCardState();
}

class _CartProductCardState extends State<cartProductCard> {
  Timer? _timer;

  void _startIncrement() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      widget.onQuantityChanged(widget.quantity + 1);
    });
  }

  void _startDecrement() {
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      if (widget.quantity > 1) {
        widget.onQuantityChanged(widget.quantity - 1);
      }
    });
  }

  void _stopTimer() {
    _timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(10, 16, 10, 16),
          margin: EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(10),
            //border: Border.all(width: 3,color: Colors.black12)
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(5),
                child: Image.network(widget.imageUrl, width: 65, height: 65),
              ),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.only(right: 30),
                      child: Text(
                        widget.title,
                        style: GTextStyle.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: black,
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      widget.weight,
                      style: GTextStyle.bodySmall.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '₹ ',
                              style: GoogleFonts.rubik(
                                color: black,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              widget.price.toStringAsFixed(0),
                              style: GoogleFonts.rubik(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '.${(widget.price * 100).toInt() % 100}',
                              style: GoogleFonts.rubik(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 5,
                            horizontal: 5,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            //border: Border.all(width: 1,color: black),
                            color: Colors.white,
                          ),
                          width: 110,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (widget.quantity > 1) {
                                    widget.onQuantityChanged(
                                      widget.quantity - 1,
                                    );
                                  }
                                },
                                onLongPressStart:
                                    (details) => _startDecrement(),
                                onLongPressEnd: (details) => _stopTimer(),
                                child: Icon(
                                  Icons.remove_circle_outline_rounded,
                                  color: black,
                                  size: 22,
                                ),
                              ),
                              Text(
                                '${widget.quantity}',
                                style: GoogleFonts.rubik(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  widget.onQuantityChanged(widget.quantity + 1);
                                },
                                onLongPressStart:
                                    (details) => _startIncrement(),
                                onLongPressEnd: (details) => _stopTimer(),
                                child: Icon(
                                  Icons.add_circle_outline_rounded,
                                  color: black,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 10,
          right: 5,
          child: IconButton(
            alignment: Alignment.center,
            constraints: BoxConstraints.tight(Size(30, 30)),
            style: ButtonStyle(
              shape: MaterialStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              overlayColor: MaterialStateProperty.all(lightRed),
              //side: MaterialStateProperty.all(BorderSide(width: 1, color: black)),
            ),
            onPressed: widget.onRemove,
            icon: Icon(
              UIcons.regularRounded.trash,
              size: 15,
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
