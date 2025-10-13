import 'package:empapp/styles/colorsStyle.dart';
import 'package:empapp/widgets/product_card.dart';
import 'package:empapp/screens/product_page.dart';
import 'package:empapp/widgets/searchfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../clipper_shape/RoundedAppBarClipper.dart';
import '../clipper_shape/RoundedAppbarShape.dart';
import '../widgets/cartButton.dart';
import 'cart_page.dart';
import '../widgets/location.dart' show GLocationWidget;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      backgroundColor: lightGrey,
      body: Stack(
        children: [
          CustomScrollView(slivers: [App_Bar(), _Body()]),
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  const GSearchBox(),
                  SizedBox(width: 10),
                  CartButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder:
                              (context) => GroceryCartScreen(
                                imageUrl:
                                    'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
                                title: 'Italian Avocado',
                                weight: '500 gm',
                                price: 17.19,
                              ),
                        ),
                      );
                    },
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

class App_Bar extends StatelessWidget {
  const App_Bar({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 180.0,
      collapsedHeight: 40,
      toolbarHeight: 40,
      pinned: true,
      backgroundColor: primaryColor,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: ClipPath(
          clipper: RoundedAppBarClipper(),
          child: Container(
            padding: EdgeInsets.fromLTRB(0, 85, 0, 0),
            decoration: BoxDecoration(color: primaryColor),
            child: GLocationWidget(),
          ),
        ),
      ),
      shape: RoundedAppBarShape(),
    );
  }
}

class _Body extends StatelessWidget {
  _Body();

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Italian Avocado',
      'weight': '450 gm.',
      'price': 17.29,
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
    },
    {
      'name': 'Fresh Mango',
      'weight': '1 kg',
      'price': 10.50,
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
    },
    {
      'name': 'Orange ',
      'weight': '1 kg',
      'price': 11,
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',
    },
    {
      'name': 'Kashmiri Apple Good Quality',
      'weight': '1 kg',
      'price': 50,
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
    },
    {
      'name': 'Organic Banana',
      'weight': '500 gm.',
      'price': 5.99,
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
    },
  ];

  final List<Map<String, dynamic>> offer = [
    {
      'title': 'Grocery',
      'subtitle': 'By 12:05pm',
      'description': 'Free Delivery',
      'backColor': Color.fromARGB(255, 247, 228, 203),
      'imageUrl': 'assets/images/avocado.png',
    },
    {
      'title': 'Wholesale',
      'subtitle': 'Today only',
      'description': 'Free Delivery',
      'backColor': Color.fromARGB(255, 255, 226, 232),
      'imageUrl': 'assets/images/beef2.png',
    },
    {
      'title': 'Jewellery',
      'subtitle': '01-10 To 12-10',
      'description': 'Best offers',
      'backColor': Color.fromARGB(255, 254, 222, 172),
      'imageUrl': 'assets/images/Necklace.png',
    },
  ];

  // Best Seller Categories with Products
  final List<Map<String, dynamic>> bestSellerCategories = [
    {
      'category': 'Fancy Products',
      'icon': PhosphorIcons.sketchLogo(),
      'products': [
        {
          'name': 'Gold Necklace',
          'price': 2500.00,
          'imageUrl': 'assets/images/Necklace.png',
        },
        {
          'name': 'Silver Ring',
          'price': 899.00,
          'imageUrl': 'assets/images/ring.png',
        },
        {
          'name': 'Gold Necklace',
          'price': 2500.00,
          'imageUrl': 'assets/images/Necklace.png',
        },
        {
          'name': 'Silver Ring',
          'price': 899.00,
          'imageUrl': 'assets/images/ring.png',
        },
      ],
    },
    {
      'category': 'Grocery Products',
      'icon': Icons.shopping_basket_outlined,
      'products': [
        {
          'name': 'Fresh Avocado',
          'price': 17.29,
          'imageUrl': 'assets/images/avocado.png',
        },
        {
          'name': 'Organic Banana',
          'price': 5.99,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcQXE76yFWjbqbfWJuu3p-22EkBLrMaVn5BeZg&s',
        },
      ],
    },
    {
      'category': 'Health & Beauty',
      'icon': PhosphorIcons.heartbeat(),
      'products': [
        {
          'name': 'Face Cream',
          'price': 299.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
        },
        {
          'name': 'Hair Oil',
          'price': 199.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',
        },
      ],
    },
    {
      'category': 'Toys & Games',
      'icon': PhosphorIcons.puzzlePiece(),
      'products': [
        {
          'name': 'Building Blocks',
          'price': 599.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRpLYul_WNmwZCVSrksDPsC-Ym9GseR3zXQoQ&s',
        },
        {
          'name': 'Puzzle Game',
          'price': 349.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
        },
      ],
    },
    {
      'category': 'Books & Stationery',
      'icon': PhosphorIcons.pencilLine(),
      'products': [
        {
          'name': 'Novel Collection',
          'price': 450.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRcIMyxBWGmWguDHLz0UWK5WtuiWISmChKeLg&s',
        },
        {
          'name': 'Notebook Set',
          'price': 150.00,
          'imageUrl':
              'https://encrypted-tbn0.gstatic.com/icons?q=tbn:ANd9GcRsjALUOtoNKuBz0liDhxlOfI-PK_rkF3y_xA&s',
        },
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: 10,
          ).copyWith(bottom: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'You might need',
                style: GoogleFonts.outfit(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => product_page()),
                  );
                },
                child: Text(
                  'See more',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFA3592D),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(
          height: 245,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 10),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(
                name: products[index]['name'],
                weight: products[index]['weight'],
                price: products[index]['price'],
                imageUrl: products[index]['imageUrl'],
              );
            },
          ),
        ),

        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            itemCount: offer.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index < offer.length - 1 ? 20 : 0,
                ),
                child: _PromotionalCard(
                  title: offer[index]['title'],
                  subtitle: offer[index]['subtitle'],
                  description: offer[index]['description'],
                  backgroundColor: offer[index]['backColor'],
                  imageUrl: offer[index]['imageUrl'],
                ),
              );
            },
          ),
        ),

        // Best Seller Section Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Best Seller',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              // TextButton(
              //   onPressed: () {},
              //   child: Text(
              //     'See all',
              //     style: GoogleFonts.outfit(
              //       fontSize: 14,
              //       fontWeight: FontWeight.w600,
              //       color: Color(0xFFA3592D),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),

        // Best Seller Categories
        ...bestSellerCategories.map((categoryData) {
          return _BestSellerCategorySection(
            category: categoryData['category'],
            icon: categoryData['icon'],
            products: categoryData['products'],
          );
        }),

        SizedBox(height: 90),
      ]),
    );
  }
}

// Best Seller Category Section Widget
class _BestSellerCategorySection extends StatelessWidget {
  final String category;
  final IconData icon;
  final List<Map<String, dynamic>> products;

  const _BestSellerCategorySection({
    required this.category,
    required this.icon,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, color: primaryColor, size: 20),
              SizedBox(width: 8),
              Text(
                category,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 210, // Card height + padding
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemBuilder: (context, idx) {
              final product = products[idx];
              return Padding(
                padding: EdgeInsets.only(right: 20),
                child: _BestSellerProductCard(
                  name: product['name'],
                  price: product['price'],
                  imageUrl: product['imageUrl'],
                ),
              );
            },
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }
}

// Best Seller Product Card Widget
class _BestSellerProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String imageUrl;

  const _BestSellerProductCard({
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  bool _isAsset(String path) {
    return !path.startsWith('http') && !path.startsWith('https');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 210,
      height: 210,
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(.1),
        borderRadius: BorderRadius.circular(12),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.05),
        //     blurRadius: 8,
        //     offset: Offset(0, 2),
        //   ),
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Center(
              child:
                  _isAsset(imageUrl)
                      ? Image.asset(imageUrl, fit: BoxFit.contain)
                      : Image.network(
                        imageUrl,

                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.broken_image,
                            size: 50,
                            color: Colors.grey,
                          );
                        },
                      ),
            ),
          ),

          // Product Info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D2D2D),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${price.toStringAsFixed(2)}',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PromotionalCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final Color backgroundColor;
  final String imageUrl;

  const _PromotionalCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.backgroundColor,
    required this.imageUrl,
  });

  bool _isAsset(String path) {
    return !path.startsWith('http') && !path.startsWith('https');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      width: 220,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2D2D2D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF8B6F47),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    description,
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFFB8B8B8),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 1,
              child:
                  _isAsset(imageUrl)
                      ? Image.asset(
                        imageUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerRight,
                      )
                      : Image.network(
                        imageUrl,
                        width: 90,
                        height: 90,
                        fit: BoxFit.contain,
                        alignment: Alignment.centerRight,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.broken_image, size: 50);
                        },
                      ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()));
}
