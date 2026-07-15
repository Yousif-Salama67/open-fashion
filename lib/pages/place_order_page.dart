import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/models/address_model.dart';
import 'package:luxury/models/card_model.dart';
import 'package:luxury/models/product_model.dart';
import 'package:luxury/widgets/check_warning_card.dart';
import 'package:luxury/widgets/checkout_summary.dart';
import 'package:luxury/widgets/custom_app_bar.dart';
import 'package:luxury/widgets/custom_header.dart';
import 'package:luxury/widgets/dialog_widget.dart';
import 'package:luxury/widgets/placeorder_details.dart';

class PlaceOrderPage extends StatefulWidget {
  const PlaceOrderPage({
    super.key,
    required this.totalPrice,
    required this.product,
    required this.qty,
  });
  final double totalPrice;
  final ProductModel product;
  final int qty;
  @override
  State<PlaceOrderPage> createState() => _PlaceOrderPageState();
}

class _PlaceOrderPageState extends State<PlaceOrderPage> {
  AddressModel? _shippingAddress;
  CardModel? _paymentMethod;

  late int itemCount;

  @override
  void initState() {
    super.initState();
    itemCount = 1;
    itemCount = widget.qty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(isBlack: false),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(20),
          CustomHeader(title: "Checkout", isBlack: true),
          Gap(30),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: SizedBox(
              width: double.infinity,

              /// Placeorder Details
              child: PlaceorderDetails(
                product: widget.product,
                qty: itemCount,
                shippingAddress: _shippingAddress,
                paymentMethod: _paymentMethod,
                onQtyChanged: (value) {
                  setState(() {
                    itemCount = value;
                  });
                },
                onAddressChanged: (address) {
                  setState(() {
                    _shippingAddress = address;
                  });
                },
                onPaymentChanged: (card) {
                  setState(() {
                    _paymentMethod = card;
                  });
                },
              ),
            ),
          ),
          Spacer(),

          /// Checkout Summary
          CheckoutSummary(
            totalText: "Total",
            footerTitle: (_shippingAddress == null || _paymentMethod == null)
                ? "Placeorder"
                : "Checkout",
            totalPrice: widget.product.price * itemCount,
            onTap: () {
              (_shippingAddress == null || _paymentMethod == null)
                  ? showDialog(
                      context: context,
                      builder: (context) {
                        return Dialog(
                          insetPadding: EdgeInsets.zero,
                          backgroundColor: Colors.transparent,
                          child: CheckoutWarningCard()
                        );
                      },
                    )
                  : showDialog(
                      context: context,
                      builder: (context) {
                        return DialogWidget();
                      },
                    );
            },
          ),
        ],
      ),
    );
  }
}
