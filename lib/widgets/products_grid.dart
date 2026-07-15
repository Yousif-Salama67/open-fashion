import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/models/product_model.dart';
import 'package:luxury/pages/checkout_page.dart';
import 'package:luxury/widgets/custom_text.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: ProductModel.products.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        childAspectRatio: 0.54,
      ),
      itemBuilder: (context, index) {
        final product = ProductModel.products[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (c) => CheckOutPage(product: product)),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image(image: AssetImage(ProductModel.products[index].image)),
              Gap(10),
              CustomText(text: product.name),
              Gap(3),
              CustomText(
                text: product.desc,
                fontSize: 13.5,
                color: Color(0xff848484),
              ),
              Gap(3),
              CustomText(
                text: "\$${product.price}".toString(),
                fontSize: 15,
                color: Color(0xffDD8560),
              ),
            ],
          ),
        );
      },
    );
  }
}
