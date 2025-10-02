import 'package:empapp/clipper_shape/RoundedOutAppBarShape.dart';
import 'package:flutter/material.dart';
import 'package:empapp/styles/style.dart';
import 'package:empapp/styles/colorsStyle.dart';
import 'package:empapp/widgets/product_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';

class ListDetailsPage extends StatelessWidget {
  final String listName;

  ListDetailsPage({required this.listName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) =>[
          SliverAppBar(
            backgroundColor: primaryColor,
            scrolledUnderElevation: 0,
            shape: RoundedOutAppBarShape(),
            title: Text(
              listName[0].toUpperCase() + listName.substring(1),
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
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Text(
            //   'Items in $listName',
            //   style: GTextStyle.bodyBold.copyWith(fontSize: 18),
            // ),
            // SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(10, 15, 0, 20),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.47,
                ),
                itemCount: 5 + 1, // Dummy count, replace with actual data
                itemBuilder: (context, index) {
                  if (index < 5) {
                    return ProductCard(
                      name: 'Product $index',
                      weight: '100 gm',
                      price: 50,
                      imageUrl: 'assets/icons/food.png',
                    );
                  } else {
                    return GestureDetector(
                      onTap: () {
                        // Implement add product functionality
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        margin: EdgeInsets.only(right: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                            bottomLeft: Radius.elliptical(120, 30),
                            bottomRight: Radius.elliptical(120, 30),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: lightGrey,
                              radius: 20,
                              child: Icon(
                                Icons.add_rounded,
                                size: 30,
                                color: Colors.deepOrange.shade900,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Add more',
                              textAlign: TextAlign.center,
                              style: GTextStyle.bodyBold.copyWith(color: primaryColor,fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
