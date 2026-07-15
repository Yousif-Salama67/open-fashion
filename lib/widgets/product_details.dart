import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/models/product_model.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:recase/recase.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails({
    super.key,
    required this.product,
    required this.itemCount,
    required this.onItemCountChanged,
  });
  final ProductModel product;
  final int itemCount;
  final ValueChanged<int> onItemCountChanged;
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  late int itemCount;

  @override
  void initState() {
    itemCount = 1;
    itemCount = widget.itemCount;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ValueChanged<int> onItemCountChanged = widget.onItemCountChanged;
    return Row(
      children: [
        Image(image: AssetImage(widget.product.image), width: 130, height: 160),
        Gap(10),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: widget.product.name.toUpperCase(),
              color: AppColors.primary,
              fontSize: 14,
              letterSpacing: 3,
              weight: FontWeight.w600,
            ),
            Gap(16),
            CustomText(
              text: widget.product.desc.titleCase,
              fontSize: 15,
              color: Color(0xff848484),
              weight: FontWeight.bold,
            ),
            Gap(16),
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    if (widget.itemCount > 1) {
                      onItemCountChanged(widget.itemCount - 1);
                    }
                  },
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/svgs/min.svg",
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                Gap(18),
                CustomText(
                  text: widget.itemCount.toString(),
                  fontSize: 18,
                  color: AppColors.primary,
                ),
                Gap(18),
                GestureDetector(
                  onTap: () {
                    onItemCountChanged(widget.itemCount + 1);
                  },
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade200, width: 1),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/svgs/plus.svg",
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Gap(16),
            CustomText(
              text: "\$${widget.product.price}".toString(),
              fontSize: 17,
              color: Color(0xffDD8560),
              weight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ],
        ),
      ],
    );
  }
}
