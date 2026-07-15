import 'package:flutter/material.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';

class DialogButton extends StatelessWidget {
  const DialogButton({
    super.key,
    required this.isBlack,
    required this.buttonTitle,
    required this.flex, required this.onTap,
  });
  final bool isBlack;
  final String buttonTitle;
  final int flex;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            border: isBlack
                ? Border.all(width: 0)
                : Border.all(color: Colors.grey.shade300, width: 1),
            color: isBlack ? AppColors.primary : Colors.white,
          ),
          child: Center(
            child: CustomText(
              text: buttonTitle.toUpperCase(),
              fontSize: 14,
              color: isBlack ? Colors.white : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
