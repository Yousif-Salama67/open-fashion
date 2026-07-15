import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/widgets/categories_list_view.dart';
import 'package:luxury/widgets/contact_info.dart';
import 'package:luxury/widgets/custom_app_bar.dart';
import 'package:luxury/widgets/custom_header.dart';
import 'package:luxury/widgets/products_grid.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(isBlack: true),
      body: Stack(
        children: [
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              "assets/texts/10.svg",
              height: 170,
              width: 170,
            ),
          ),
          Positioned(
            top: 75,
            left: 50,
            right: 0,
            child: SvgPicture.asset("assets/texts/October.svg", height: 53),
          ),
          Positioned(
            top: 145,
            left: 40,
            right: 0,
            child: SvgPicture.asset("assets/texts/Collection.svg", height: 17),
          ),

          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: Column(
                children: [
                  Gap(185),
                  Image(image: AssetImage("assets/cover/cover1.png")),
                  Gap(20),

                  /// Show Products Grid
                  ProductsGrid(),
                  Gap(30),
                  CustomHeader(title: "You may also like",isBlack: false,),
                  Gap(25),
                  CategoriesListView(),
                  Gap(50),
                  ContactInfo(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
