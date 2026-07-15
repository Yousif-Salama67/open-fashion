import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/widgets/custom_text.dart';

class CustomShippingInfoContainer extends StatelessWidget {
  const CustomShippingInfoContainer({
    super.key,
    required this.hasTitle,
    this.title,
    required this.methodTitle,
    required this.icon,
    required this.isFree,
  });
  final bool hasTitle;
  final String? title;
  final String methodTitle;
  final Widget icon;
  final bool isFree;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        hasTitle
            ? CustomText(
                text: title!.toUpperCase(),
                fontSize: 17,
                color: Color(0xff848484),
                letterSpacing: 3,
                weight: FontWeight.w500,
              )
            : SizedBox.shrink(),
        Gap(10),
        Container(
          width: double.infinity,
          height: 70,
          decoration: BoxDecoration(
            color: Color(0xfff9f9f9),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: methodTitle,
                  fontSize: 19,
                  color: Color(0xff555555),
                  weight: FontWeight.w500,
                ),
                Row(
                  children: [
                    isFree
                        ? Padding(
                            padding: const EdgeInsets.only(right: 13),
                            child: CustomText(
                              text: "Free".toUpperCase(),
                              fontSize: 19,
                              color: Color(0xff555555),
                              weight: FontWeight.w500,
                            ),
                          )
                        : SizedBox.shrink(),
                    icon,
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}