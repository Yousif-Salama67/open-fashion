import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:luxury/models/address_model.dart';
import 'package:luxury/widgets/custom_text.dart';
import 'package:recase/recase.dart';

class AddressInfo extends StatefulWidget {
  const AddressInfo({super.key,    required this.shippingAddress});
    final AddressModel? shippingAddress;
  @override
  State<AddressInfo> createState() => _AddressInfoState();
}

class _AddressInfoState extends State<AddressInfo> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: "${widget.shippingAddress!.firstName} ${widget.shippingAddress!.lastName}".titleCase,
                    color: AppColors.primary,
                    fontSize: 22,
                    weight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                  Gap(10),
                  CustomText(
                    text: widget.shippingAddress!.address.titleCase,
                    fontSize: 17,
                    color: Color(0xff555555),
                    weight: FontWeight.w500,
                  ),
                  Gap(10),
                  CustomText(
                    text: "${widget.shippingAddress!.city}, ${widget.shippingAddress!.state} ${widget.shippingAddress!.zipCode}".titleCase,
                    fontSize: 17,
                    color: Color(0xff555555),
                    weight: FontWeight.w500,
                  ),
                  Gap(10),
                  CustomText(
                    text: widget.shippingAddress!.phoneNumber,
                    fontSize: 17,
                    color: Color(0xff555555),
                    weight: FontWeight.w500,
                  ),
                ],
              ),
              Spacer(),
              SvgPicture.asset(
                "assets/svgs/arrow.svg",
                width: 30,
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
