import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/pages/home_page.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:luxury/widgets/dialog_button.dart';

class DialogWidget extends StatelessWidget {
  const DialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,

      child: Padding(
        padding: const EdgeInsets.fromLTRB(15, 0, 15, 80),
        child: Container(
          width: double.infinity,
          height: 530,
          decoration: BoxDecoration(color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Cancel Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: SvgPicture.asset(
                        "assets/pop/cancel.svg",
                        width: 30,
                      ),
                    ),
                  ],
                ),
                Gap(15),
                CustomText(
                  text: "Payment success".toUpperCase(),
                  fontSize: 22,
                  weight: FontWeight.w400,
                  letterSpacing: 5,
                  color: AppColors.primary,
                ),
                Gap(70),
                SvgPicture.asset("assets/pop/done.svg"),
                Gap(40),
                CustomText(
                  text: "Your payment was success",
                  fontSize: 18,
                  weight: FontWeight.w400,
                  letterSpacing: 1,
                  color: AppColors.primary,
                ),
                Gap(12),
                CustomText(
                  text: "Payment ID 15263541",
                  weight: FontWeight.w400,
                  letterSpacing: 1,
                  color: Color(0xff555555),
                ),
                Gap(20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 120),
                  child: Image(
                    image: AssetImage("assets/svgs/line.png"),
                    color: AppColors.primary,
                  ),
                ),
                Gap(20),
                CustomText(
                  text: "Rate your purchase",
                  fontSize: 18,
                  weight: FontWeight.w400,
                  letterSpacing: 1,
                  color: AppColors.primary,
                ),
                Gap(13),
                Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Spacer(),
                    SvgPicture.asset("assets/pop/emogi1.svg", width: 35),
                    Gap(30),
                    SvgPicture.asset("assets/pop/emogi2.svg", width: 35),
                    Gap(30),
                    SvgPicture.asset("assets/pop/emogi3.svg", width: 35),
                    Spacer(),
                  ],
                ),
                Gap(50),
                Row(
                  children: [
                    DialogButton(
                      isBlack: true,
                      buttonTitle: "Continue Shopping",
                      flex: 5,
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const HomePage()),
                          (route) => false,
                        );
                      },
                    ),
                    Gap(10),
                    DialogButton(
                      onTap: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => const HomePage()),
                          (route) => false,
                        );
                      },
                      isBlack: false,
                      buttonTitle: "Back to home",
                      flex: 4,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
