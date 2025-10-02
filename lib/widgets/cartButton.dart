import 'package:auto_size_text/auto_size_text.dart';
import 'package:empapp/styles/colorsStyle.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';

import '../screens/cart_page.dart'; // Import the badges package

class CartButton extends StatelessWidget {
  final int? itemCount; // Number of items in the cart
  final double? CartSize; // Number of items in the cart
  final VoidCallback? onPressed;

  const CartButton({super.key,  this.itemCount,this.CartSize,this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      clipBehavior: Clip.none, // Allows badge to overflow
      children: [
        IconButton.filled(
          icon: Icon(UIcons.regularRounded.shopping_cart,size: 18,color: Colors.black,),
          onPressed: onPressed ?? (){
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => GroceryCartScreen(
                  imageUrl: 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
                  title: 'Italian Avocado',
                  weight: '500 gm',
                  price: 14.19,
                ),
              ),
            );
          },
          style: IconButton.styleFrom(
            backgroundColor: Color(0xFFFFFFFF),
            maximumSize: Size(45, 45),
            minimumSize: Size(45, 45),
            fixedSize: Size(CartSize ?? 45, CartSize ?? 45),
          ),
        ),
        if (itemCount != null) // Show badge only if itemCount > 0
          badges.Badge(
            badgeContent: Text(
              itemCount.toString(),
              style: GoogleFonts.rubik(color: Colors.white, fontSize: 7,fontWeight: FontWeight.w600),
            ),
            badgeStyle: badges.BadgeStyle(
              badgeColor: lightRed,
              borderSide: BorderSide(width: 1,color: Colors.white),
              padding: EdgeInsets.all(4),
            ),
            badgeAnimation: badges.BadgeAnimation.scale(),
          ),
      ],
    );
  }
}
