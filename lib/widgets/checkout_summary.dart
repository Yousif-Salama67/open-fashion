import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_footer.dart';
import 'package:luxury/widgets/custom_text.dart';

class CheckoutSummary extends StatefulWidget {
  const CheckoutSummary({
    super.key,
    required this.totalPrice,
    required this.onTap,
    required this.footerTitle, required this.totalText,
  });
  final double totalPrice;
  final VoidCallback onTap;
  final String footerTitle;
  final String totalText;

  @override
  State<CheckoutSummary> createState() => _CheckoutSummaryState();
}

class _CheckoutSummaryState extends State<CheckoutSummary> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: widget.totalText.toUpperCase(),
                  color: AppColors.primary,
                  fontSize: 18,
                  weight: FontWeight.w500,
                  letterSpacing: 4,
                ),
                CustomText(
                  text: "\$${widget.totalPrice}",
                  fontSize: 17,
                  color: Color(0xffDD8560),
                  weight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ],
            ),
          ),
          Gap(25),
          GestureDetector(
            onTap: widget.onTap,
            child: CustomFooter(title: widget.footerTitle, isIcon: true),
          ),
        ],
      ),
    );
  }
}