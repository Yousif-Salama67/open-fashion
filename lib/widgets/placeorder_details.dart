import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/models/address_model.dart';
import 'package:luxury/models/card_model.dart';
import 'package:luxury/models/product_model.dart';
import 'package:luxury/pages/add_adress_page.dart';
import 'package:luxury/pages/add_card.dart';
import 'package:luxury/widgets/address_info.dart';
import 'package:luxury/widgets/custom_shipping_info_container.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:luxury/widgets/payment_info.dart';
import 'package:luxury/widgets/product_details.dart';

// ignore: must_be_immutable
class PlaceorderDetails extends StatefulWidget {
  PlaceorderDetails({
    super.key,
    this.shippingAddress,
    this.paymentMethod,
    required this.product,
    required this.qty,
    required this.onQtyChanged,
    required this.onAddressChanged,
    required this.onPaymentChanged,
  });
  AddressModel? shippingAddress;
  CardModel? paymentMethod;
  final ProductModel product;
  final int qty;
  final ValueChanged<int> onQtyChanged;
  final ValueChanged<AddressModel> onAddressChanged;
  final ValueChanged<CardModel> onPaymentChanged;

  @override
  State<PlaceorderDetails> createState() => _PlaceorderDetailsState();
}

class _PlaceorderDetailsState extends State<PlaceorderDetails> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Shippng Address
        widget.shippingAddress == null
            ? CustomText(
                text: "Shipping adress".toUpperCase(),
                fontSize: 17,
                color: Color(0xff848484),
                letterSpacing: 3,
                weight: FontWeight.w500,
              )
            : SizedBox.shrink(),
        widget.shippingAddress != null
            /// Address Info
            ? GestureDetector(
                onTap: () async {
                  final AddressModel? address =
                      await Navigator.push<AddressModel>(
                        context,
                        MaterialPageRoute(
                          builder: (c) => AddAdressPage(
                            shippingAddress: widget.shippingAddress,
                          ),
                        ),
                      );
                  if (address != null) {
                    widget.onAddressChanged(address);
                  }
                },
                child: AddressInfo(shippingAddress: widget.shippingAddress),
              )
            : GestureDetector(
                onTap: () async {
                  final AddressModel? address =
                      await Navigator.push<AddressModel>(
                        context,
                        MaterialPageRoute(builder: (c) => AddAdressPage()),
                      );
                  if (address != null) {
                    widget.onAddressChanged(address);
                  }
                },
                child: widget.shippingAddress == null
                    ? CustomShippingInfoContainer(
                        hasTitle: false,
                        isFree: false,
                        methodTitle: "Add shipping adress",
                        icon: SvgPicture.asset(
                          "assets/svgs/plus.svg",
                          width: 28,
                          color: AppColors.primary,
                        ),
                      )
                    : SizedBox.shrink(),
              ),
        Gap(15),

        /// Payment Method
        widget.paymentMethod == null
            ? CustomText(
                text: "Payment method".toUpperCase(),
                fontSize: 17,
                color: Color(0xff848484),
                letterSpacing: 3,
                weight: FontWeight.w500,
              )
            // Payment Info
            : PaymentInfo(
                onPaymentChanged: widget.onPaymentChanged,
                paymentMethod: widget.paymentMethod,
              ),
        widget.paymentMethod == null
            ? GestureDetector(
                onTap: () async {
                  final CardModel? card = await Navigator.push<CardModel>(
                    context,
                    MaterialPageRoute(builder: (c) => AddCard()),
                  );
                  if (card != null) {
                    widget.onPaymentChanged(card);
                  }
                },
                child: CustomShippingInfoContainer(
                  hasTitle: false,
                  isFree: false,
                  methodTitle: "select payment method",
                  icon: Icon(
                    Icons.keyboard_arrow_down_sharp,
                    size: 35,
                    color: Color(0xff555555),
                  ),
                ),
              )
            : SizedBox.shrink(),
        Gap(15),

        /// Shipping Method
        (widget.shippingAddress == null || widget.paymentMethod == null)
            ? CustomShippingInfoContainer(
                hasTitle: true,
                title: "Shipping Method",
                isFree: true,
                methodTitle: "Pickup at store",
                icon: Icon(
                  Icons.keyboard_arrow_down_sharp,
                  size: 35,
                  color: Color(0xff555555),
                ),
              )
            : ProductDetails(
                product: widget.product,
                itemCount: widget.qty,
                onItemCountChanged: widget.onQtyChanged,
              ),
      ],
    );
  }
}
