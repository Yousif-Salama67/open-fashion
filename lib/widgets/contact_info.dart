import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:luxury/widgets/open_contact_profile.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 335,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => openContactProfile("https://x.com/YousifSalama18"),
                child: FaIcon(
                  FontAwesomeIcons.twitter,
                  color: Colors.white,
                  size: 29,
                ),
              ),
              Gap(35),
              GestureDetector(
                onTap: () => openContactProfile(
                  "https://www.instagram.com/yousif.a.salama?utm_source=qr",
                ),
                child: FaIcon(
                  FontAwesomeIcons.instagram,
                  color: Colors.white,
                  size: 29,
                ),
              ),
              Gap(35),
              GestureDetector(
                onTap: () => openContactProfile("https://www.facebook.com/yousif.salama.96"),
                child: FaIcon(FontAwesomeIcons.facebook, color: Colors.white, size: 29)),
            ],
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 125),
            child: Image(image: AssetImage("assets/svgs/line.png")),
          ),
          Gap(20),
          Center(
            child: CustomText(
              text:
                  "yousifsalama67@gmail.com\n      +20 115 284 2377\n   08:00 - 22:00 - Everyday",
              weight: FontWeight.w400,
              letterSpacing: 0.5,
              maxLines: 3,
              lineHeight: 2,
            ),
          ),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 125),
            child: Image(image: AssetImage("assets/svgs/line.png")),
          ),
          Gap(20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomText(
                text: "About",
                fontSize: 20,
                weight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
              Gap(30),
              CustomText(
                text: "Contact",
                fontSize: 20,
                weight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
              Gap(30),
              CustomText(
                text: "Blog",
                fontSize: 20,
                weight: FontWeight.w400,
                letterSpacing: 0.5,
              ),
            ],
          ),
          Gap(30),
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: CustomText(
              text: "Copyright© Yousif Salama All Rights Reserved.",
              color: Color(0xff848484),
            ),
          ),
        ],
      ),
    );
  }
}
