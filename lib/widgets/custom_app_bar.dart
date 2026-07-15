// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.isBlack});
  final bool isBlack;
  @override
  Size get preferredSize => const Size.fromHeight(75);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
      child: AppBar(
        backgroundColor: isBlack ? AppColors.primary : Colors.white,
        leadingWidth: 35,
        leading: SvgPicture.asset(
          "assets/svgs/Menu.svg",
          color: isBlack ? Colors.white : AppColors.primary,
        ),
        centerTitle: true,
        title: SvgPicture.asset(
          "assets/logo/logo-bg.svg",
          color: isBlack ? Colors.white : AppColors.primary,
          height: 35,
          width: 80,
        ),
        actions: [
          SvgPicture.asset(
            "assets/svgs/Search.svg",
            height: 30,
            width: 30,
            color: isBlack ? Colors.white : AppColors.primary,
          ),
          Gap(20),
          SvgPicture.asset(
            "assets/svgs/shopping bag.svg",
            color: isBlack ? Colors.white : AppColors.primary,
            height: 30,
            width: 30,
          ),
        ],
      ),
    );
  }
}