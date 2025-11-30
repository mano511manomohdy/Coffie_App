import 'package:creativa_coffe/core/utils/app_colors.dart';
import 'package:creativa_coffe/core/utils/text_style.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CustomOptionButton extends StatelessWidget {
  const CustomOptionButton({
    super.key,
    required this.icon,
    required this.title,
  });
  final IconData icon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: AppColors.gray),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.gray, size: 16),
          Gap(8),
          Text(title, style: getSmallTextStyle(context, color: AppColors.gray)),
        ],
      ),
    );
  }
}
