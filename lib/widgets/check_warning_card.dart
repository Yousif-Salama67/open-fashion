import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/widgets/custom_text.dart';

class CheckoutWarningCard extends StatelessWidget {
  const CheckoutWarningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:  EdgeInsets.symmetric(horizontal: 20),
      padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      height: 110,
      decoration: BoxDecoration(
        color: Color(0xffFFF8F2),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Color(0xffD4AF37), // Gold
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xffD4AF37).withOpacity(.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.info_outline_rounded,
              color: Color(0xffD4AF37),
              size: 28,
            ),
          ),
Gap(16),
           Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "Almost Ready",
                    fontSize: 18,
                    weight: FontWeight.w700,
                    color: Color(0xff222222),   
                ),
                Gap(6),
                CustomText(
                  text:
                      "Please add your address and credit card before placing your order.",
                  fontSize: 14.5,
                  lineHeight: 1.5,
                  color: Color(0xff666666),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
