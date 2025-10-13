import 'package:empapp/widgets/cartButton.dart';
import 'package:empapp/styles/colorsStyle.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';
import '../clipper_shape/RoundedOutAppBarShape.dart';

// void main() {
//   runApp(
//     MaterialApp(debugShowCheckedModeBanner: false, home: ProductDetailsPage()),
//   );
// }

class ProductDetailsPage extends StatefulWidget {
  final String imageUrl;
  final String name;
  final String price;
  final String kg;

  ProductDetailsPage({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.kg,
  });

  @override
  _ProductDetailsPageState createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  int quantity = 1;
  int cartCount = 0;
  bool isDescriptionExpanded = false;
  void addToCart() {
    setState(() {
      cartCount += quantity;
    });
  }

  bool isScrolled = false; // Track scroll state
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      if (_scrollController.offset >= 15 && !isScrolled) {
        setState(() {
          isScrolled = true; // AppBar is collapsed
        });
      } else if (_scrollController.offset < 15 && isScrolled) {
        setState(() {
          isScrolled = false; // AppBar is expanded
        });
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) => [
                    SliverAppBar(
                      backgroundColor: primaryColor,
                      shape: RoundedOutAppBarShape(),
                      title: Text(
                        'Product Details',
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
                      actionsPadding: EdgeInsets.symmetric(horizontal: 16),
                      actions: [CartButton(itemCount: cartCount, CartSize: 40)],
                      expandedHeight: 100,
                      collapsedHeight: 100,
                      toolbarHeight: 60,
                      pinned: true,
                    ),
                  ],
              body: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: 80,
                ), // Avoid overlap with bottom buttons
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.network(widget.imageUrl, height: 180)),
                    SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.6,
                            child: Text(
                              widget.name,
                              style: GoogleFonts.outfit(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal.shade900,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                width: 1.5,
                                color: Colors.grey.shade200,
                              ),
                            ),
                            child: Icon(
                              Icons.favorite_border,
                              color: primaryColor,
                              size: 19,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.kg,
                            style: GoogleFonts.rubik(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 15),
                          Row(
                            children: [
                              Text(
                                "₹${widget.price}",
                                style: GoogleFonts.rubik(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Spacer(),
                              Container(
                                padding: EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.purple.shade200,
                                      Colors.purple,
                                    ],
                                    radius: 1,
                                    focal: Alignment.topCenter,
                                    focalRadius: 0.1,
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.bolt,
                                  color: Colors.white,
                                  size: 10,
                                ),
                              ),
                              SizedBox(width: 5),
                              Text(
                                "Available on fast delivery",
                                style: GoogleFonts.outfit(
                                  fontSize: 10,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Divider(
                            thickness: 1,
                            color: Colors.grey.shade100,
                            height: 25,
                          ),
                          Text(
                            "100% satisfaction guarantee. If you experience any issues like missing items, poor quality, late arrival, or unprofessional service...",
                            style: GoogleFonts.outfit(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 5),
                          if (isDescriptionExpanded)
                            Column(
                              children: [
                                Text(
                                  "We ensure that all our products are of the highest quality, carefully packaged, and delivered with care.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "If you're not completely satisfied with your purchase, please contact us and we will make it right.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          if (isDescriptionExpanded)
                            Column(
                              children: [
                                Text(
                                  "We ensure that all our products are of the highest quality, carefully packaged, and delivered with care.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "If you're not completely satisfied with your purchase, please contact us and we will make it right.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          if (isDescriptionExpanded)
                            Column(
                              children: [
                                Text(
                                  "We ensure that all our products are of the highest quality, carefully packaged, and delivered with care.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  "If you're not completely satisfied with your purchase, please contact us and we will make it right.",
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          SizedBox(height: 5),
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isDescriptionExpanded = !isDescriptionExpanded;
                              });
                            },
                            child: Text(
                              isDescriptionExpanded ? "Read Less" : "Read More",
                              style: GoogleFonts.outfit(
                                color: primaryColor,
                                fontSize: 12,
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
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: Container(
                    height: 49,
                    decoration: BoxDecoration(
                      color: Color(0xFFF3EFEC),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          icon: Icon(
                            Icons.remove_circle_outline_sharp,
                            color: primaryColor,
                            size: 30,
                          ),
                          onPressed: () {
                            setState(() {
                              if (quantity > 1) quantity--;
                            });
                          },
                        ),
                        Text(
                          "$quantity",
                          style: GoogleFonts.rubik(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: primaryColor,
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.add_circle_outline_sharp,
                            color: primaryColor,
                            size: 30,
                          ),
                          onPressed: () {
                            setState(() {
                              quantity++;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: SizedBox(
                    height: 49,
                    child: ElevatedButton.icon(
                      onPressed: addToCart,
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: buttonColor,
                        padding: EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      icon: Icon(
                        UIcons.regularRounded.shopping_cart,
                        size: 18,
                        color: primaryColor,
                      ),
                      label: Text(
                        "Add to cart",
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: text,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
