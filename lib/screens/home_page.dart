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
        backgroundColor: primaryColor, // Optional: Make it invisible
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      extendBody: true,
      backgroundColor: lightGrey,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              App_Bar(),
              _Body(),
              // SliverList(
              //   delegate: SliverChildBuilderDelegate((context, index) {
              //     return ListTile(title: Text('Item $index'));
              //   }, childCount: 50),
              // ),
            ],
          ),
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
      collapsedHeight: 50,
      toolbarHeight: 50,
      pinned: true,
      backgroundColor: primaryColor,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.pin,
        background: ClipPath(
          clipper: RoundedAppBarClipper(),
          child: Container(
            padding: EdgeInsets.fromLTRB(0, 80, 0, 0),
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

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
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
                    MaterialPageRoute(
                      builder: (context) => product_page(),
                    ), // Replace with your page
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
          height: 245, // Adjust height as per card size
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
      ]),
    );
  }
}

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen()));
}
