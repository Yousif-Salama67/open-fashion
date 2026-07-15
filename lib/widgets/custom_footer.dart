import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';

class CustomFooter extends StatelessWidget {
  const CustomFooter({super.key, required this.title, required this.isIcon,});
  final bool isIcon;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 75,
      decoration: BoxDecoration(color: AppColors.primary),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            isIcon
                ? SvgPicture.asset(
                    "assets/svgs/shopping bag.svg",
                    width: 25,
                    color: Colors.white,
                  )
                : SizedBox.shrink(),
            Gap(20),
            CustomText(
              text: title.toUpperCase(),
              letterSpacing: 2,
              weight: FontWeight.bold,
              fontSize: 17,
            ),
          ],
        ),
      ),
    );
  }
}