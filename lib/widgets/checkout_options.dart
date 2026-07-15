import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';

class CheckoutOptions extends StatelessWidget {
  const CheckoutOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Column(
        children: [
          Divider(
            thickness: 1,
            color: Color(0xffe6e6e6),
            endIndent: 10,
            indent: 10,
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              children: [
                SizedBox(
                  width: 25,
                  height: 25,
                  child: SvgPicture.asset(
                    "assets/svgs/promo.svg",
                  ),
                ),
                Gap(15),
                CustomText(text: "Add promo code", color: AppColors.primary),
              ],
            ),
          ),
          Gap(10),
          Divider(
            thickness: 1,
            color: Color(0xffe6e6e6),
            endIndent: 10,
            indent: 10,
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 25,
                      height: 25,
                      child: SvgPicture.asset(
                        "assets/svgs/delivery.svg",
                        fit: BoxFit.contain,
                      ),
                    ),
                    Gap(15),
                    CustomText(text: "Delivery", color: AppColors.primary),
                  ],
                ),
                CustomText(text: "Free", color: AppColors.primary),
              ],
            ),
          ),
          Gap(10),
          Divider(
            thickness: 1,
            color: Color(0xffe6e6e6),
            endIndent: 10,
            indent: 10,
          ),
        ],
      ),
    );
  }
}
