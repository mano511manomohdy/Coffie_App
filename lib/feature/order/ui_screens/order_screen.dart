import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/core/utils/text_style.dart';
import 'package:creativa_coffe/feature/home/ui_screen/controller/cubit/size_cubit.dart';
import 'package:creativa_coffe/feature/order/widgets/custom_option_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int num = 0;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SizeCubit(),
      child: Scaffold(
        backgroundColor: AppColors.grayColor,
        appBar: AppBar(
          backgroundColor: AppColors.grayColor,
          leading: Icon(
            Icons.arrow_back_ios,
            size: 20,
            color: AppColors.darkcolor,
          ),
          centerTitle: true,
          title: Text(
            "order",
            style: getBodyTextStyle(
              context,
              color: AppColors.darkcolor,
              fontsize: 18,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22.0),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.gray,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: BlocBuilder<SizeCubit, String>(
                      builder: (ctx, state) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: state == 'delivered'
                                      ? AppColors.primaryColor
                                      : AppColors.gray,
                                ),
                                child: TextButton(
                                  onPressed: () {
                                    ctx.read<SizeCubit>().SetSize("delivered");
                                  },
                                  child: Text(
                                    "Deliver",
                                    textAlign: TextAlign.center,
                                    style: getBodyTextStyle(
                                      context,
                                      color: state == 'delivered'
                                          ? AppColors.whiteColor
                                          : AppColors.darkcolor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Gap(10),
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: state == 'picked'
                                      ? AppColors.primaryColor
                                      : AppColors.gray,
                                ),
                                child: TextButton(
                                  onPressed: () {
                                    ctx.read<SizeCubit>().SetSize("picked");
                                  },
                                  child: Text(
                                    "Pick Up",
                                    textAlign: TextAlign.center,
                                    style: getBodyTextStyle(
                                      context,
                                      color: state == 'picked'
                                          ? AppColors.whiteColor
                                          : AppColors.darkcolor,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Gap(15),
                  Text(
                    "Delivery Address",
                    style: getBodyTextStyle(
                      context,
                      color: AppColors.darkcolor,
                    ),
                  ),
                  Gap(8),
                  Text(
                    "Jl. Kpg Sutoyo",
                    style: getBodyTextStyle(
                      context,
                      color: AppColors.darkcolor,
                      fontWeight: FontWeight.w600,
                      fontsize: 14,
                    ),
                  ),
                  Gap(8),
                  Text(
                    "Kpg. Sutoyo No. 620, Bilzen, Tanjungbalai.",
                    style: getBodyTextStyle(
                      context,
                      color: AppColors.gray,
                      fontWeight: FontWeight.w600,
                      fontsize: 12,
                    ),
                  ),
                  Gap(8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomOptionButton(
                        icon: Icons.edit_location_alt_outlined,
                        title: "Edit Address",
                      ),
                      Gap(8),
                      CustomOptionButton(
                        icon: Icons.notes_outlined,
                        title: "Add Note",
                      ),
                    ],
                  ),
                  Gap(6),
                  Divider(),
                  Gap(6),
                  Row(
                    children: [
                      Image.asset(
                        "assets/images/coffe2.png",
                        width: 60,
                        height: 60,
                      ),
                      Gap(10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Cappucino",
                            style: getBodyTextStyle(
                              context,
                              color: AppColors.darkcolor,
                            ),
                          ),
                          Text(
                            "with Chocolate",
                            style: getSmallTextStyle(
                              context,
                              color: AppColors.gray,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.remove,
                              color: AppColors.darkcolor,
                            ),
                            onPressed: () {
                              setState(() {
                                if (num > 0) {
                                  num--;
                                }
                              });
                            },
                          ),
                          Gap(5),
                          Text(
                            num.toString(),
                            style: getBodyTextStyle(
                              context,
                              color: AppColors.darkcolor,
                            ),
                          ),
                          Gap(5),
                          Center(
                            child: IconButton(
                              icon: Icon(Icons.add, color: AppColors.darkcolor),
                              onPressed: () {
                                setState(() {
                                  num++;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Divider(thickness: 1),
                  Container(
                    height: 60,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.whiteColor,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 22.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Image.asset("assets/icons/Discount.png"),
                          Gap(15),
                          Text(
                            "1 Discount is applied",
                            style: getBodyTextStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Gap(20),
                  Text("Payment Summary", style: getBodyTextStyle(context)),
                  Gap(20),
                  Row(children: [Text("price"), Spacer(), Text("\$4.53")]),
                  Gap(10),
                  Row(
                    children: [Text("Delivery Fee"), Spacer(), Text("\$4.53")],
                  ),
                  Gap(10),

                  Divider(),
                  Gap(10),

                  Row(
                    children: [Text("Total Payment"), Spacer(), Text("\$5.53")],
                  ),
                  Gap(15),
                  Row(
                    children: [
                      Image.asset("assets/icons/moneys.png"),
                      Gap(10),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 5),
                        width: 60,
                        height: 30,
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            "cash",
                            style: getBodyTextStyle(
                              context,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      ),
                      Gap(10),
                      Text("\$5.53"),
                      Spacer(),
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: AppColors.gray,
                        child: Center(
                          child: Icon(
                            Icons.more_horiz,
                            color: AppColors.darkcolor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  Container(
                    width: double.infinity,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        "Order",
                        style: getBodyTextStyle(
                          context,
                          color: AppColors.whiteColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
