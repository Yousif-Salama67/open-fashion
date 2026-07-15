import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key, required this.title, required this.isBlack});
  final String title;
  final bool isBlack;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: CustomText(
            text: title.toUpperCase(),
            fontSize: 22,
            weight: FontWeight.w400,
            letterSpacing: 5,
            color: isBlack? AppColors.primary : Colors.white,
          ),
        ),
        Gap(10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 120),
          child: Image(
            image: AssetImage("assets/svgs/line.png"),
            color: isBlack ?AppColors.primary: Colors.white,
          ),
        ),
      ],
    );
  }
}