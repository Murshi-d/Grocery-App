import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uicons/uicons.dart';
import '../styles/colorsStyle.dart';
import '../widgets/cartButton.dart';
import '../widgets/product_card.dart';
import '../widgets/searchfield.dart';
import '../clipper_shape/RoundedAppBarClipper.dart';
import '../layoutPage.dart';

final List<Map<String, dynamic>> products = [
  {
    'name': 'Italian Avocado',
    'weight': '450 gm.',
    'price': 17.29,
    'category': 'Fruits',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
  },
  {
    'name': 'Fresh Mango',
    'weight': '1 kg',
    'price': 10.50,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
  },
  {
    'name': 'Kashmiri Apple Good Quality',
    'weight': '1 kg',
    'price': 50,
    'category': 'Bakery',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
  },
  {
    'name': 'Organic Banana',
    'weight': '500 gm.',
    'price': 5.99,
    'category': 'Friuts',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
  {
    'name': 'Italian Avocado',
    'weight': '450 gm.',
    'price': 17.29,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
  },
  {
    'name': 'Fresh Mango',
    'weight': '1 kg',
    'price': 10.50,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
  },
  {
    'name': 'Kashmiri Apple Good Quality',
    'weight': '1 kg',
    'price': 50,
    'category': 'Bakery',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
  },
  {
    'name': 'Organic Banana',
    'weight': '500 gm.',
    'price': 5.99,
    'category': 'Vegetables',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
  {
    'name': 'Carret',
    'weight': '250 gm.',
    'price': 15.09,
    'category': 'Vegetables',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
  {
    'name': 'Orange ',
    'weight': '1 kg',
    'price': 11,
    'category': 'Fruits',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',
  },
  {
    'name': 'Italian Avocado',
    'weight': '450 gm.',
    'price': 17.29,
    'category': 'Fruits',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
  },
  {
    'name': 'Fresh Mango',
    'weight': '1 kg',
    'price': 10.50,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
  },
  {
    'name': 'Kashmiri Apple Good Quality',
    'weight': '1 kg',
    'price': 50,
    'category': 'Bakery',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
  },
  {
    'name': 'Organic Banana',
    'weight': '500 gm.',
    'price': 5.99,
    'category': 'Friuts',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
  {
    'name': 'Italian Avocado',
    'weight': '450 gm.',
    'price': 17.29,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
  },
  {
    'name': 'Fresh Mango',
    'weight': '1 kg',
    'price': 10.50,
    'category': 'Dairy',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
  },
  {
    'name': 'Kashmiri Apple Good Quality',
    'weight': '1 kg',
    'price': 50,
    'category': 'Bakery',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
  },
  {
    'name': 'Orange ',
    'weight': '1 kg',
    'price': 11,
    'category': 'Fruits',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',
  },
  {
    'name': 'Organic Banana',
    'weight': '500 gm.',
    'price': 5.99,
    'category': 'Vegetables',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
  {
    'name': 'Carret',
    'weight': '250 gm.',
    'price': 15.09,
    'category': 'Vegetables',
    'imageUrl':
        'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
  },
];

class product_page extends StatefulWidget {
  const product_page({super.key});

  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<product_page>
    with TickerProviderStateMixin {
  String selectedCategory = 'All';
  bool _showCategories = true;
  double _appBarHeight = 300;

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 'All') {
      return products;
    } else {
      return products
          .where((product) => product['category'] == selectedCategory)
          .toList();
    }
  }

  void updateSelectedCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  void updateShowCategories(bool show) {
    setState(() {
      _showCategories = show;
      _appBarHeight = show ? 280 : 200;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(_appBarHeight),
        child: ClipPath(
          clipper: RoundedAppBarClipper(),
          child: Container(
            color: primaryColor,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBar(
                  backgroundColor: primaryColor,
                  elevation: 0,
                  scrolledUnderElevation: 0,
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
                              builder: (context) => LayoutPage(),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),

                // Animate size and opacity for category list
                AnimatedSize(
                  duration: Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                  child: Column(
                    children: [
                      (_showCategories)
                          ? SizedBox(
                            height: 80,
                            child: AnimatedOpacity(
                              opacity: 1.0,
                              duration: Duration(milliseconds: 600),
                              curve: Curves.linear,
                              child: _CategoryList(
                                selectedCategory: selectedCategory,
                                onCategorySelected: updateSelectedCategory,
                              ),
                            ),
                          )
                          : SizedBox(height: 20),
                      SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: NotificationListener<ScrollNotification>(
        onNotification: (scrollNotification) {
          if (scrollNotification is ScrollUpdateNotification) {
            if (scrollNotification.metrics.pixels <= 0) {
              if (!_showCategories) updateShowCategories(true);
            } else if (scrollNotification.scrollDelta! > 0) {
              if (_showCategories) updateShowCategories(false);
            } else {
              if (!_showCategories) updateShowCategories(true);
            }
          }
          return true;
        },
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: GSearchBox(),
            ),
            SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(10, 5, 0, 20),
                cacheExtent: 1000,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.47,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) {
                  final product = filteredProducts[index];
                  return ProductCard(
                    name: product['name'],
                    weight: product['weight'],
                    price: product['price'],
                    imageUrl: product['imageUrl'],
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
  final List<String> categories = [
    'All',
    'Fruits',
    'Vegetables',
    'Dairy',
    'Bakery',
  ];
  final String selectedCategory;
  final Function(String) onCategorySelected;

  _CategoryList({
    required this.selectedCategory,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      physics: BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        bool isSelected = selectedCategory == categories[index];
        return InkWell(
          onTap: () => onCategorySelected(categories[index]),
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 5),
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
            child: Center(
              child: Text(
                categories[index],
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? buttonColor : Colors.white38,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SlowScrollPhysics extends ScrollPhysics {
  const SlowScrollPhysics({ScrollPhysics? parent}) : super(parent: parent);

  @override
  SlowScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return SlowScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double applyPhysicsToUserOffset(ScrollMetrics position, double offset) {
    // Slow down the scroll speed for category list scroll
    return offset * 0.3;
  }
}
