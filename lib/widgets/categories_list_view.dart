import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/models/category_model.dart';
import 'package:luxury/widgets/custom_text.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 390,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: CategoryModel.categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          final category = CategoryModel.categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  image: AssetImage(category.image),
                  height: 350,
                  width: 280,
                  fit: BoxFit.cover,
                ),
                Gap(15),
                CustomText(
                  text: category.name.toUpperCase(),
                  fontSize: 14,
                  weight: FontWeight.w400,
                  letterSpacing: 3,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
