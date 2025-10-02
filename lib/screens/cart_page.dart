import 'dart:async';

import 'package:empapp/clipper_shape/RoundedAppbarShape.dart';
import 'package:empapp/styles/ButtonStyle.dart';
import 'package:empapp/widgets/cart_product_card.dart';
import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:uicons/uicons.dart';

import '../clipper_shape/RoundedOutAppBarShape.dart';
import '../clipper_shape/RoundedTopcurve.dart';
import '../dummy1.dart';
import '../widgets/TextInputField.dart';
import '../widgets/cartButton.dart';
import '../styles/colorsStyle.dart';
import 'delivery_address_input_page.dart';
import 'delivery_address_page.dart';

class GroceryCartScreen extends StatefulWidget {
  final String imageUrl;
  final String title;
  final String weight;
  final double price;

  const GroceryCartScreen({
    Key? key,
    required this.imageUrl,
    required this.title,
    required this.weight,
    required this.price,
  }) : super(key: key);

  @override
  _GroceryCartScreenState createState() => _GroceryCartScreenState();
}

class _GroceryCartScreenState extends State<GroceryCartScreen> {
  List<Map<String, dynamic>> cartItems = [];
  LatLng? selectedLocation;

  void _showLocationPicker() async {
    final result = await showDialog(
      context: context,
      builder: (BuildContext context) {
        return DeliveryAddressPage();
      },
    );

    // if (result != null) {
    //   print('Selected Location: ${result['location']}');
    //   print('Address: ${result['address']}');
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text('Address: ${result['address']},${result['location']}')),
    //   );
    // }
  }



  @override
  void initState() {
    super.initState();

    // Initialize cart items inside initState
    cartItems = List.generate(
      11,
          (index ) => {
        'imageUrl': widget.imageUrl,
        'title': widget.title,
        'weight': widget.weight,
        'price': widget.price,
        'quantity': 1,
      },
    );
  }

  void updateQuantity(int index, int newQuantity) {
    setState(() {
      cartItems[index]['quantity'] = newQuantity;
    });
  }

  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  double calculateSubtotal() {
    double subtotal = 0.0;
    for (var item in cartItems) {
      subtotal += item['price'] * item['quantity'];
    }
    return subtotal;
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: NestedScrollView(
              headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) => [
                SliverAppBar(
                  backgroundColor: primaryColor,
                  scrolledUnderElevation: 0,
                  shape: RoundedOutAppBarShape(),
                  title: Text(
                    'Cart',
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
              ],
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    ListView.builder(
                      padding: EdgeInsets.all(16),
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return cartProductCard(
                          imageUrl: cartItems[index]['imageUrl'],
                          title: cartItems[index]['title'],
                          weight: cartItems[index]['weight'],
                          price: cartItems[index]['price'],
                          quantity: cartItems[index]['quantity'],
                          onQuantityChanged: (newQuantity) => updateQuantity(index, newQuantity),
                          onRemove: () => removeItem(index),
                        );
                      },
                    ),
                    Divider(color: Colors.grey.shade200, indent: 16, endIndent: 16),
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextInputField(
                            containerColor: Colors.grey.shade200,
                            height: 50,
                            contentPadding: EdgeInsets.symmetric(horizontal: 15,vertical: 4),
                            hintText: 'Add Promo',
                            hintStyle: GTextStyle.bodySmall.copyWith(color: Colors.black26),
                            textStyle: GTextStyle.bodySmall.copyWith(color: Colors.black),
                            labelStyle: GTextStyle.bodySmall.copyWith(color: Colors.black26),
                            borderRadius: 30,
                            maxLines: 1,
                            minLines: 1,
                            suffixIcon: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                fixedSize: Size.fromHeight(40),
                                backgroundColor: primaryColor,
                                foregroundColor: buttonColor,
                              ),
                              child: Text('Apply', style: GTextStyle.bodySmall),
                            ),
                          ),
                          SizedBox(height: 20),
                          SummaryRow(title: 'Subtotal', amount: '₹ ${calculateSubtotal().toStringAsFixed(2)}'),
                          SummaryRow(title: 'Delivery fee', amount: '₹ 5.00'),
                          SummaryRow(title: 'Taxes', amount: '₹ 0.00'),
                          Divider(color: lightGrey),
                          SummaryRow(
                            title: 'Total',
                            amount: '₹ ${(calculateSubtotal() + 5).toStringAsFixed(2)}',
                            isTotal: true,
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color : Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(10)
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.fromLTRB(20, 0, 10, 0),
                              minTileHeight: 20,
                              leading: PhosphorIcon(PhosphorIconsDuotone.package,color: Colors.black,size: 27,duotoneSecondaryOpacity: 0.5,),
                              title: Text("Delivery Address", style: GTextStyle.bodyBold.copyWith(fontSize: 13),),
                              subtitle: Text('Select your Address', style: GTextStyle.bodyMedium.copyWith(fontSize: 10)),
                              //trailing: Button(onPressed: onPressed, child: child),
                              trailing: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  elevation: 0,
                                  minimumSize: Size(60, 30),
                                  maximumSize: Size(70, 30),
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                onPressed: _showLocationPicker,
                                child: Text(
                                  'Select',
                                  style: GTextStyle.bodyBold.copyWith(fontSize: 12, color: primaryColor),
                                ),
                              ),

                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 15, 10, 10),
            child: Button(
              onPressed: () {
                showModalBottomSheet(
                  backgroundColor: Colors.white,
                  context: context,
                  shape: RoundedOutTopShape(),
                  builder: (context) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 30,),
                          Text(
                            "Choose Delivery Method",
                            style: GoogleFonts.outfit(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 20,),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    // Handle delivery selection
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    margin: EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      // boxShadow: [
                                      //   BoxShadow(
                                      //     color: Colors.black12,
                                      //     blurRadius: 5,
                                      //     spreadRadius: 1,
                                      //     offset: Offset(0, 3),
                                      //   ),
                                      // ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        PhosphorIcon(PhosphorIconsFill.truck, color: primaryColor,  size: 24,),
                                        SizedBox(width: 10),
                                        Text(
                                          "Delivery",
                                          style: GoogleFonts.outfit(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10,),
                              Expanded(
                                child:  GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    // Handle delivery selection
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 16),
                                    margin: EdgeInsets.symmetric(vertical: 10),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      // boxShadow: [
                                      //   BoxShadow(
                                      //     color: Colors.black12,
                                      //     blurRadius: 5,
                                      //     spreadRadius: 1,
                                      //     offset: Offset(0, 3),
                                      //   ),
                                      // ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.store_rounded, color: primaryColor,  size: 24,),
                                        SizedBox(width: 10),
                                        Text(
                                          "Pickup",
                                          style: GoogleFonts.outfit(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: primaryColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),
                        ],
                      ),
                    );
                  },
                );
              },
              child: Text(
                "Checkout ₹ ${(calculateSubtotal() + 5).toStringAsFixed(2)}",
                style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: text),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class SummaryRow extends StatelessWidget {
  final String title;
  final String amount;
  final bool isTotal;

  SummaryRow({required this.title, required this.amount, this.isTotal = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GTextStyle.bodySmall.copyWith(
                fontSize: isTotal ? 16 : 14,
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
                color: isTotal ? primaryColor : Colors.black38
            ),
          ),
          Text(
            amount,
            style: GTextStyle.bodySmall.copyWith(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? primaryColor : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}