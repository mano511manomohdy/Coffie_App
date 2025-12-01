import 'package:creativa_coffe/core/extenstions/navigator.dart';
import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/core/utils/text_style.dart';
import 'package:creativa_coffe/feature/bottom_nav_bar/bottom_nav_bar.dart';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});
  @override
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    return Scaffold(
      //backgroundColor: AppColors.darkcolor,
      body: Container(
        width: double.infinity,
        height: h,
        decoration: BoxDecoration(color: AppColors.darkcolor),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: h * 0.65,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/image3.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(22.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      textAlign: TextAlign.center,
                      "Coffee so good,\n your taste buds\n will love it.",
                      style: getHeadLineTextStyle(
                        height: 1.1,

                        fontWeight: FontWeight.w600,
                        context,
                        color: AppColors.whiteColor,
                      ),
                    ),
                    Gap(20),
                    Text(
                      textAlign: TextAlign.center,
                      "The best grain, the finest roast,\n the powerful flavor.",
                      style: getSmallTextStyle(
                        context,
                        color: AppColors.gray,
                        fontsize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(20),
                    GestureDetector(
                      onTap: () async {
                        final SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        await prefs.setBool("isLogged", true);
                        context.pushTo(BottomNavBar());
                      },
                      child: Container(
                        width: w,
                        height: h * 0.05,
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/icons/logo googleg 48dp.png",
                              height: 20,
                            ),
                            Gap(15),
                            Text(
                              "Continue with Google",
                              style: getSmallTextStyle(
                                context,
                                color: AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
