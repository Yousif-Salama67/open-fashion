import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/models/card_model.dart';
import 'package:luxury/pages/add_card.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:recase/recase.dart';

// ignore: must_be_immutable
class PaymentInfo extends StatefulWidget {
  PaymentInfo({super.key, required this.onPaymentChanged,this.paymentMethod});
  CardModel? paymentMethod;
    final ValueChanged<CardModel> onPaymentChanged;

  @override
  State<PaymentInfo> createState() => _PaymentInfoState();
}

class _PaymentInfoState extends State<PaymentInfo> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(color: Colors.grey.shade500),
        Gap(10),
        GestureDetector(
          onTap: () async {
            final CardModel? card = await Navigator.push<CardModel>(
              context,
              MaterialPageRoute(
                builder: (c) => AddCard(paymentMethod: widget.paymentMethod),
              ),
            );
            if (card != null) {
              widget.onPaymentChanged(card);
            }
          },
          child: Row(
            children: [
              SvgPicture.asset(widget.paymentMethod!.cardType, width: 75),
              Gap(15),
              CustomText(
                text:
                    "Credit card ending ••••${widget.paymentMethod!.cardNumber.toString().substring(widget.paymentMethod!.cardNumber.length - 2)}"
                        .titleCase,
                color: AppColors.primary,
                fontSize: 17,
              ),
              Spacer(),
              SvgPicture.asset(
                "assets/svgs/arrow.svg",
                width: 30,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
        Gap(10),
        Divider(color: Colors.grey.shade300),
      ],
    );
  }
}
