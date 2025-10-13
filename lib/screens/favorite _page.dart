import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:empapp/clipper_shape/RoundedAppbarShape.dart';
import 'package:empapp/widgets/product_card.dart';
import 'package:empapp/widgets/searchfield.dart';
import 'package:empapp/styles/style.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:uicons/uicons.dart';
import '../clipper_shape/RoundedTopcurve.dart';
import '../widgets/TextInputField.dart';
import '../styles/ButtonStyle.dart';
import '../widgets/cartButton.dart';
import '../styles/colorsStyle.dart';
import 'favorite_list_page.dart';

class favorite_page extends StatefulWidget {
  @override
  _favorite_pageState createState() => _favorite_pageState();
}

class _favorite_pageState extends State<favorite_page> {
  List<String> favoriteLists = []; // Stores the names of created lists

  void createNewContainer() {
    TextEditingController _listNameController = TextEditingController();

    showModalBottomSheet(
      useSafeArea: true,
      context: context,
      isScrollControlled: true,
      shape: RoundedOutTopShape(),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            bottom: MediaQuery.of(context).viewInsets.bottom + 25,
            top: 50,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Create new list',
                style: GTextStyle.bodyBold.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              TextInputField(
                controller: _listNameController,
                height: 55,
                hintText: 'List name',
                borderRadius: 10,
                borderside: BorderSide(width: 1, color: Colors.black26),
              ),
              SizedBox(height: 15),
              Button(
                onPressed: () {
                  String listName = _listNameController.text.trim();
                  if (listName.isNotEmpty) {
                    setState(() {
                      favoriteLists.add(
                        listName,
                      ); // Store list name instead of widgets
                    });
                    Navigator.pop(context); // Close the bottom sheet
                  }
                },
                child: Text(
                  'Done',
                  style: GTextStyle.bodyMedium.copyWith(
                    color: primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      body: NestedScrollView(
        headerSliverBuilder:
            (BuildContext context, bool innerBoxIsScrolled) => [
              SliverAppBar(
                backgroundColor: primaryColor,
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
                pinned: true,
              ),
            ],
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: TextButton(
                  onPressed: createNewContainer,
                  style: ButtonStyle(
                    overlayColor: MaterialStateProperty.all(Colors.transparent),
                    padding: MaterialStateProperty.all(
                      EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        PhosphorIconsFill.plusCircle,
                        size: 34,
                        color: lightRed,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Create new list',
                        style: GTextStyle.bodyBold.copyWith(
                          color: primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Display list dynamically from favoriteLists
              Column(
                children:
                    favoriteLists.map((listName) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      ListDetailsPage(listName: listName),
                            ),
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            vertical: 5,
                            horizontal: 15,
                          ),
                          padding: EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        listName,
                                        style: GTextStyle.bodyBold.copyWith(
                                          fontSize: 17,
                                        ),
                                      ),
                                      Text(
                                        '5 items',
                                        style: GTextStyle.bodyMedium.copyWith(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        alignment: Alignment.center,
                                        constraints: BoxConstraints.tight(
                                          Size(35, 35),
                                        ),
                                        style: ButtonStyle(
                                          overlayColor:
                                              MaterialStateProperty.all(
                                                lightRed,
                                              ),
                                          side: MaterialStateProperty.all(
                                            BorderSide(
                                              width: 1,
                                              color: lightGrey,
                                            ),
                                          ),
                                        ),
                                        onPressed: () {},
                                        icon: Icon(
                                          UIcons.regularRounded.trash,
                                          size: 15,
                                          color: Colors.black,
                                        ),
                                      ),
                                      IconButton(
                                        alignment: Alignment.center,
                                        constraints: BoxConstraints.tight(
                                          Size(35, 35),
                                        ),
                                        style: ButtonStyle(
                                          overlayColor:
                                              MaterialStateProperty.all(
                                                Colors.black12,
                                              ),
                                          side: MaterialStateProperty.all(
                                            BorderSide(
                                              width: 1,
                                              color: lightGrey,
                                            ),
                                          ),
                                        ),
                                        onPressed: () {},
                                        icon: Icon(
                                          UIcons
                                              .regularRounded
                                              .shopping_cart_add,
                                          size: 15,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              StaggeredGrid.count(
                                crossAxisCount: 3,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                children: [
                                  StaggeredGridTile.count(
                                    crossAxisCellCount: 1,
                                    mainAxisCellCount: 1,
                                    child: productImage(
                                      'assets/icons/beef.png',
                                    ),
                                  ),
                                  StaggeredGridTile.count(
                                    crossAxisCellCount: 1,
                                    mainAxisCellCount: 1,
                                    child: productImage(
                                      'assets/icons/cookie.png',
                                    ),
                                  ),
                                  StaggeredGridTile.count(
                                    crossAxisCellCount: 1,
                                    mainAxisCellCount: 1,
                                    child: Column(
                                      children: [
                                        Expanded(
                                          child: productImage(
                                            'assets/icons/cupcake.png',
                                            padding: 5,
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        Expanded(
                                          child: productImage(
                                            'assets/icons/food.png',
                                            padding: 5,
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
                      );
                    }).toList(),
              ),
              GridView.builder(
                padding: const EdgeInsets.fromLTRB(10, 10, 0, 90),
                cacheExtent: 1000,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 2,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.47,
                ),
                itemCount: 15,
                itemBuilder: (context, index) {
                  return ProductCard(
                    name: 'Avocado',
                    weight: '100 gm',
                    price: 50,
                    imageUrl:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZ_iLM5m00H7QT4gT6ghuc9X2aF_TSAaCdVg&s',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget productImage(String url, {double padding = 10.0}) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: lightGrey,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image:
                url.startsWith('http') || url.startsWith('https')
                    ? NetworkImage(url) as ImageProvider
                    : AssetImage(url),
            fit: BoxFit.scaleDown,
          ),
        ),
      ),
    );
  }
}
