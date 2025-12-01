import 'package:creativa_coffe/core/extenstions/navigator.dart';
import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/core/utils/text_style.dart';
import 'package:creativa_coffe/feature/home/model/grid_view_model.dart';
import 'package:creativa_coffe/feature/home/ui_screen/details.dart';
import 'package:creativa_coffe/feature/home/widget/header_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selected = 0;

  List<String> CoffeeTypes = [
    "Cappuccino",
    "Machiato",
    "Latte",
    "Frappe",
    "French Press",
    "Moka",
  ];

  List<CoffeeModel> coffees = [
    CoffeeModel(
      image: "assets/images/image3.png",
      title: "Cappucino",
      subtitle: "with Chocolate",
      price: 4.53,
      rating: 4.8,
    ),
    CoffeeModel(
      image: "assets/images/coffe2.png",
      title: "Machiato",
      subtitle: "with Chocolate",
      price: 4.53,
      rating: 4.8,
    ),
    CoffeeModel(
      image: "assets/images/coffe3.png",
      title: "Frappe",
      subtitle: "with Chocolate",
      price: 4.53,
      rating: 4.8,
    ),
    CoffeeModel(
      image: "assets/images/coffe4.png",
      title: "Moka",
      subtitle: "with Chocolate",
      price: 4.53,
      rating: 4.8,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(flex: 1, child: HeaderWidget()),

              // -------------------- CONTENT AREA --------------------
              Expanded(
                flex: 2,
                child: Padding(
                  padding: EdgeInsets.only(top: h * 0.13, bottom: 80),
                  child: Container(
                    color: AppColors.whiteColor,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ------- Coffee Types Tabs -------
                        SizedBox(
                          height: 40,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: CoffeeTypes.length,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            itemBuilder: (context, index) {
                              bool isSelected = selected == index;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selected = index;
                                  });
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : AppColors.grayColor,
                                  ),
                                  child: Text(
                                    CoffeeTypes[index],
                                    style: getBodyTextStyle(
                                      context,
                                      color: isSelected
                                          ? Colors.white
                                          : AppColors.darkcolor,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 12),

                        // -------------------- GRID VIEW --------------------
                        Expanded(
                          child: GridView.builder(
                            // shrinkWrap: true,
                            // physics: NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 14,
                                  mainAxisSpacing: 20,
                                  childAspectRatio: 0.72,
                                ),
                            itemCount: coffees.length,
                            itemBuilder: (context, index) {
                              var coffee = coffees[index];

                              return GestureDetector(
                                onTap: () {
                                  context.pushTo(
                                    ProductDetailScreen(
                                      imageUrl: coffee.image,
                                      name: coffee.title,
                                      subtitle: coffee.subtitle,
                                      price: coffee.price,
                                    ),
                                  );
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.06),
                                        blurRadius: 5,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // IMAGE + RATING
                                      Stack(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                const BorderRadius.only(
                                                  topLeft: Radius.circular(18),
                                                  topRight: Radius.circular(18),
                                                ),
                                            child: Image.asset(
                                              coffee.image,
                                              height: 90,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),

                                          Positioned(
                                            top: 8,
                                            left: 8,
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 4,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: Colors.black.withOpacity(
                                                  0.5,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.star,
                                                    color: Colors.orange,
                                                    size: 14,
                                                  ),
                                                  const SizedBox(width: 3),
                                                  Text(
                                                    coffee.rating.toString(),
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),

                                      // SPACING
                                      const SizedBox(height: 5),

                                      // TITLE + SUBTITLE
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              coffee.title,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              coffee.subtitle,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                            const SizedBox(height: 12),

                                            // PRICE + ADD BUTTON
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "\$ ${coffee.price}",
                                                  style: const TextStyle(
                                                    fontSize: 17,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                Container(
                                                  width: 32,
                                                  height: 32,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        AppColors.primaryColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.add,
                                                    color: Colors.white,
                                                    size: 18,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ------------- Poster Image -------------
          Positioned(
            top: h * 0.25,
            right: 22,
            left: 22,
            child: Image.asset(
              "assets/images/poster.png",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
