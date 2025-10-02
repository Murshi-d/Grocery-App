import 'package:empapp/clipper_shape/RoundedAppBarClipper.dart';
import 'package:empapp/clipper_shape/RoundedAppbarShape.dart';
import 'package:empapp/widgets/searchfield.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/cartButton.dart';
import '../styles/colorsStyle.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: catogory());
  }
}

class catogory extends StatelessWidget {
  const catogory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: NestedScrollView(
        headerSliverBuilder:
            (context, innerBoxIsScrolled) => [
              SliverAppBar(
                scrolledUnderElevation: 0,
                automaticallyImplyLeading: false,
                shape: RoundedAppBarShape(),
                title: GSearchBox(),
                centerTitle: true,
                actionsPadding: EdgeInsets.only(right: 16),
                actions: [CartButton(CartSize: 40)],
                expandedHeight: 100,
                collapsedHeight: 100,
                toolbarHeight: 70,
                backgroundColor: primaryColor,
                pinned: true,
              ),
            ],
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPromoBanner(),
              _buildCategoryTitle(),
              _buildCategoryGrid(),
              SizedBox(height: 70,),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Align(
      alignment: Alignment.center,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          color: Color(0xFFB8703F),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Get 10% off groceries with Plus+ T&C Apply",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Spend \$30.00 to get 5%",
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        "All categories",
        style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.teal.shade900,
        ),
      ),
    );
  }

  Widget _buildCategoryGrid() {
    return GridView.count(
      padding: EdgeInsets.all(16),
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.8,
      children: [
        buildCategoryCard("Meats", "Frozen Meal", 'assets/icons/beef.png'),
        buildCategoryCard("Vegetable", "Markets", 'assets/icons/vegetable.png',),
        buildCategoryCard("Fruits", "Comical free", 'assets/icons/food.png'),
        buildCategoryCard("Breads", "Burnt", 'assets/icons/white-bread.png'),
        buildCategoryCard("Snacks", "Evening", 'assets/icons/cupcake.png'),
        buildCategoryCard("Bakery", "Meal and Flour", 'assets/icons/cookie.png',),
        buildCategoryCard("Milk & Dairy", "Pure Dairy Delights", "assets/icons/dairy-products.png",),
        buildCategoryCard("Cleaners", "Spark Clean Solutions", "assets/icons/bucket.png",),
        buildCategoryCard("Meats", "Frozen Meal", 'assets/icons/beef.png'),
        buildCategoryCard("Vegetable", "Markets", 'assets/icons/vegetable.png',),
        buildCategoryCard("Fruits", "Comical free", 'assets/icons/food.png'),
        buildCategoryCard("Breads", "Burnt", 'assets/icons/white-bread.png'),
        buildCategoryCard("Snacks", "Evening", 'assets/icons/cupcake.png'),
        buildCategoryCard("Bakery", "Meal and Flour", 'assets/icons/cookie.png',),
        buildCategoryCard("Milk & Dairy", "Pure Dairy Delights", "assets/icons/dairy-products.png",),
        buildCategoryCard("Cleaners", "Spark Clean Solutions", "assets/icons/bucket.png",),
      ],
    );
  }

  Widget buildCategoryCard(String title, String subtitle, String imagePath) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     blurRadius: 3,
        //     offset: Offset(0, 0),
        //   ),
        // ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.teal.shade900,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.outfit(
                  fontSize: 10,
                  color: Colors.teal.shade900,
                ),
              ),


            ],
          ),
          Align(
            alignment: Alignment.bottomRight,
            child: Image.asset(
              imagePath,
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
