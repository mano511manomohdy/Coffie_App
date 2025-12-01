import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/feature/home/ui_screen/controller/cubit/size_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailScreen extends StatefulWidget {
  final String imageUrl;
  final String name;
  final String subtitle;
  final double price;

  const ProductDetailScreen({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.subtitle,
    required this.price,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    // Responsive sizes
    final double imageHeight = height * 0.30;
    final double titleFont = width * 0.065;
    final double subtitleFont = width * 0.04;
    final double descriptionFont = width * 0.04;
    final double priceFont = width * 0.07;
    final double buttonFont = width * 0.045;

    return BlocProvider(
      create: (context) => SizeCubit(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "Detail",
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.black),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        backgroundColor: Colors.white,
        body: LayoutBuilder(
          builder: (context, constraints) {
            bool isTablet = constraints.maxWidth > 600;

            return SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(isTablet ? 30 : 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        widget.imageUrl,
                        height: isTablet ? height * 0.35 : imageHeight,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // TITLE
                    Text(
                      widget.name,
                      style: TextStyle(
                        fontSize: titleFont,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: subtitleFont,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 20),
                        const SizedBox(width: 4),
                        Text(
                          "4.8 (230)",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: subtitleFont,
                          ),
                        ),
                        const Spacer(),
                        Icon(Icons.coffee, color: AppColors.primaryColor),
                        const SizedBox(width: 10),
                        Icon(Icons.local_drink, color: AppColors.primaryColor),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Description",
                      style: TextStyle(
                        fontSize: subtitleFont + 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      "A cappuccino is a 150 ml beverage with espresso coffee and steamed milk…",
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: descriptionFont,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "Size",
                      style: TextStyle(
                        fontSize: subtitleFont + 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),

                    BlocBuilder<SizeCubit, String>(
                      builder: (context, state) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: ["S", "M", "L"].map((size) {
                            bool isSelected = size == state;

                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: GestureDetector(
                                onTap: () =>
                                    context.read<SizeCubit>().SetSize(size),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: isTablet ? 16 : 12,
                                    horizontal: isTablet ? 40 : 28,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primaryColor
                                          : Colors.grey.shade300,
                                    ),
                                    color: isSelected
                                        ? AppColors.primaryColor
                                        : Colors.white,
                                  ),
                                  child: Text(
                                    size,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: subtitleFont,
                                      color: isSelected
                                          ? AppColors.whiteColor
                                          : Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    const SizedBox(height: 30),

                    // PRICE + BUTTON
                    Row(
                      children: [
                        Text(
                          "\$ ${widget.price.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: priceFont,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                        const Spacer(),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            padding: EdgeInsets.symmetric(
                              horizontal: isTablet ? 45 : 40,
                              vertical: isTablet ? 22 : 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Buy Now",
                            style: TextStyle(
                              fontSize: buttonFont,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
