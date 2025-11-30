import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/core/utils/text_style.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkcolor,
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Location",
                        style: getSmallTextStyle(
                          context,
                          color: AppColors.whiteColor,
                          fontsize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "Bilzen,Tanjungbalai",
                        style: getSmallTextStyle(
                          context,
                          color: AppColors.whiteColor,
                          fontsize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  "assets/images/women.png",
                  width: 40,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ],
            ),
            Gap(20),
            TextFormField(
              decoration: InputDecoration(
                suffixIcon: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Image.asset(
                    "assets/images/Frame 10.png",
                    width: 40,
                    height: 40,
                  ),
                ),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: AppColors.whiteColor),
                      Gap(4),
                      Text(
                        "Search coffee",
                        style: getSmallTextStyle(
                          context,
                          color: AppColors.gray,
                        ),
                      ),
                    ],
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.red),
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.primaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                fillColor: AppColors.darkGray,
                filled: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
