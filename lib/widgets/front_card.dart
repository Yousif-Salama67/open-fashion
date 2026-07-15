import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:recase/recase.dart';

class FrontCard extends StatelessWidget {
  const FrontCard({
    super.key,
    required this.cardName,
    required this.cardNumber,
    required this.expiryDate,
  });

  final String cardName;
  final String cardNumber;
  final String expiryDate;

  String get cardType => cardNumber.startsWith("4")
      ? "assets/svgs/visa.svg"
      : ((cardNumber.length >= 2 &&
                int.tryParse(cardNumber.substring(0, 2)) != null &&
                int.parse(cardNumber.substring(0, 2)) >= 51 &&
                int.parse(cardNumber.substring(0, 2)) <= 55) ||
            (cardNumber.length >= 4 &&
                int.tryParse(cardNumber.substring(0, 4)) != null &&
                int.parse(cardNumber.substring(0, 4)) >= 2221 &&
                int.parse(cardNumber.substring(0, 4)) <= 2720))
      ? "assets/svgs/Mastercard.svg"
      : "";
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        width: double.infinity,
        height: 220,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              right: cardNumber.startsWith("4") ? 18 : 12,
              top: cardNumber.startsWith("4") ? -10 : 12,
              // left: 0,
              child: cardType.isEmpty
                  ? SizedBox.shrink()
                  : SvgPicture.asset(cardType, width: 75),
            ),
            Positioned(
              bottom: 20,
              right: 0,
              left: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomText(text: cardName.titleCase),
                        Spacer(),
                        CustomText(text: expiryDate),
                      ],
                    ),
                    Gap(15),
                    CustomText(text: cardNumber),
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
