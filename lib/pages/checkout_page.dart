import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/pages/place_order_page.dart';
import 'package:luxury/widgets/checkout_options.dart';
import 'package:luxury/widgets/checkout_summary.dart';
import 'package:luxury/widgets/custom_app_bar.dart';
import 'package:luxury/widgets/custom_header.dart';
import 'package:luxury/models/product_model.dart';
import 'package:luxury/widgets/product_details.dart';

class CheckOutPage extends StatefulWidget {
  const CheckOutPage({super.key, required this.product});
  final ProductModel product;

  @override
  State<CheckOutPage> createState() => _CheckOutPageState();
}

class _CheckOutPageState extends State<CheckOutPage> {
  int itemCount = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(isBlack: false),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  Gap(20),
                  CustomHeader(title: "Checkout",isBlack: true,),
                  Gap(25),
                  ProductDetails(
                    product: widget.product,
                    itemCount: itemCount,
                    onItemCountChanged: (newCount) {
                      setState(() {
                        itemCount = newCount;
                      });
                    },
                  ),
                  Gap(20),
                  CheckoutOptions(),
                ],
              ),
            ),
          ),
          Spacer(),
          CheckoutSummary(
            totalText: "Est. Total",
            footerTitle: "Checkout",
            totalPrice: widget.product.price * itemCount,
            onTap: () {
              setState(() {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => PlaceOrderPage(totalPrice: widget.product.price * itemCount, product: widget.product,qty: itemCount,)),
                );
              });
            },
          ),
        ],
      ),
    );
  }
}
