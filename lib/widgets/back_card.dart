import 'package:flutter/material.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/custom_text.dart';

class BackCard extends StatelessWidget {
  const BackCard({super.key, required this.cvv});
 final String cvv;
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
        child: Column(
          children: [
            const SizedBox(height: 20),
      
            Container(height: 40, width: double.infinity, color: Colors.black),
      
            const SizedBox(height: 30),
      
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 40,
                width: double.infinity,
                color: Colors.white,
                alignment: Alignment.centerRight,
                padding: EdgeInsets.only(right: 10),
                child: CustomText(
                  text: cvv,
                  fontSize: 20,
                  weight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
