import 'package:empapp/clipper_shape/RoundedAppBarClipper.dart';
import 'package:empapp/widgets/location.dart';
import 'package:empapp/widgets/product_card.dart';
import 'package:empapp/widgets/searchfield.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';
import '../clipper_shape/RoundedAppbarShape.dart';
import '../widgets/cartButton.dart';
import '../styles/colorsStyle.dart';
import 'home_page.dart';
import '../layoutPage.dart';

final List<Map<String, dynamic>> products = [
  {'name': 'Italian Avocado', 'weight': '450 gm.', 'price': 17.29,'category': 'Fruits', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',},
  {'name': 'Fresh Mango', 'weight': '1 kg', 'price': 10.50,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',},
  {'name': 'Kashmiri Apple Good Quality', 'weight': '1 kg', 'price': 50,'category': 'Bakery', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',},
  {'name': 'Organic Banana', 'weight': '500 gm.', 'price': 5.99,'category': 'Friuts', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},
  {'name': 'Italian Avocado', 'weight': '450 gm.', 'price': 17.29,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',},
  {'name': 'Fresh Mango', 'weight': '1 kg', 'price': 10.50,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',},
  {'name': 'Kashmiri Apple Good Quality', 'weight': '1 kg', 'price': 50,'category': 'Bakery', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',},
  {'name': 'Organic Banana', 'weight': '500 gm.', 'price': 5.99,'category': 'Vegetables', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},
  {'name': 'Carret', 'weight': '250 gm.', 'price': 15.09,'category': 'Vegetables', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},
  {'name': 'Orange ', 'weight': '1 kg', 'price': 11,'category': 'Fruits', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',},
  {'name': 'Italian Avocado', 'weight': '450 gm.', 'price': 17.29,'category': 'Fruits', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',},
  {'name': 'Fresh Mango', 'weight': '1 kg', 'price': 10.50,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',},
  {'name': 'Kashmiri Apple Good Quality', 'weight': '1 kg', 'price': 50,'category': 'Bakery', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',},
  {'name': 'Organic Banana', 'weight': '500 gm.', 'price': 5.99,'category': 'Friuts', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},
  {'name': 'Italian Avocado', 'weight': '450 gm.', 'price': 17.29,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',},
  {'name': 'Fresh Mango', 'weight': '1 kg', 'price': 10.50,'category': 'Dairy', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',},
  {'name': 'Kashmiri Apple Good Quality', 'weight': '1 kg', 'price': 50,'category': 'Bakery', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',},
  {'name': 'Orange ', 'weight': '1 kg', 'price': 11,'category': 'Fruits', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',},
  {'name': 'Organic Banana', 'weight': '500 gm.', 'price': 5.99,'category': 'Vegetables', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},
  {'name': 'Carret', 'weight': '250 gm.', 'price': 15.09,'category': 'Vegetables', 'imageUrl': 'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',},

];

class product_page extends StatefulWidget {
  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<product_page> {
  String selectedCategory = 'All';
  ScrollController _scrollController = ScrollController();
  double _appBarHeight = 150;
  bool _showCategories = true;

  @override
  // void initState() {
  //   super.initState();
  //   _scrollController.addListener(() {
  //     if (_scrollController.position.userScrollDirection == ScrollDirection.reverse) {
  //       setState(() {
  //         _appBarHeight = 80;
  //         _showCategories = false;
  //       });
  //     } else if (_scrollController.position.userScrollDirection == ScrollDirection.forward) {
  //       setState(() {
  //         _appBarHeight = 150;
  //         _showCategories = true;
  //       });
  //     }
  //   });
  // }


  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 'All') {
      return products;
    } else {
      return products.where((product) => product['category'] == selectedCategory).toList();
    }
  }

  void updateSelectedCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appBarHeight),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 600), // Adjust the duration for smoothness
          curve: Curves.slowMiddle, // Smooth transition effect
          height: 150,
          child: ClipPath(
            clipper: RoundedAppBarClipper(),
            child: Container(
              color: primaryColor,
              child: Column(
                children: [
                  AppBar(
                    backgroundColor: primaryColor,
                    scrolledUnderElevation: 0,
                    elevation: 0,
                    centerTitle: true,
                    title: Text(
                      'Daily Foods',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    actionsPadding: EdgeInsets.symmetric(horizontal: 16),
                    actions: [CartButton(CartSize: 40)],
                    leadingWidth: 76,
                    leading: Padding(
                      padding: EdgeInsets.symmetric(vertical: 5),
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
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => LayoutPage()
                                ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  if (_showCategories)
                    _CategoryList(
                      selectedCategory: selectedCategory,
                      onCategorySelected: updateSelectedCategory,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification is ScrollUpdateNotification) {
            if (scrollNotification.metrics.pixels <= 0) {
              // At the top -> Show Categories
              if (!_showCategories) {
                setState(() {
                  _appBarHeight = 150;
                  _showCategories = true;
                });
              }
            } else if (scrollNotification.scrollDelta! > 0) {
              // Scrolling down -> Hide Categories
              if (_showCategories) {
                setState(() {
                  _appBarHeight = 80;
                  _showCategories = false;
                });
              }
            }else {
              if (_appBarHeight != 150) {
                setState(() {
                  _appBarHeight = 150;
                  _showCategories = true;
                });
              }
            }
          }
          return true;
        },
        child: Column(
          children: [
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                  child: GSearchBox(),
                ),
                SizedBox(height: 10,),
              ],
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(10, 5, 0, 20),
                //physics: const BouncingScrollPhysics(),
                cacheExtent: 1000,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.47,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  return ProductCard(
                    //key: ValueKey(filteredProducts[index]['name']),
                    name: filteredProducts[index]['name'],
                    weight: filteredProducts[index]['weight'],
                    price: filteredProducts[index]['price'],
                    imageUrl: filteredProducts[index]['imageUrl'],
                  );
                },
              ),
            ),
          ],
        ),
      ),

    );
  }
}

class _CategoryList extends StatelessWidget {
  final List<String> categories = ['All', 'Fruits', 'Vegetables', 'Dairy', 'Bakery'];
  final String selectedCategory;
  final Function(String) onCategorySelected;

  _CategoryList({required this.selectedCategory, required this.onCategorySelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => onCategorySelected(categories[index]),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 5),
              padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  categories[index],
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: selectedCategory == categories[index] ? buttonColor : Colors.white38,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
