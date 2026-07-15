import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:luxury/models/card_model.dart';
import 'package:luxury/widgets/back_card.dart';
import 'package:luxury/widgets/card_date_input_formater.dart';
import 'package:luxury/widgets/card_number_input_formater.dart';
import 'package:luxury/widgets/custom_app_bar.dart';
import 'package:luxury/widgets/custom_footer.dart';
import 'package:luxury/widgets/custom_header.dart';
import 'package:luxury/widgets/custom_text_field.dart';
import 'package:luxury/widgets/front_card.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key, this.paymentMethod});
  final CardModel? paymentMethod;
  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {
  String cardName = "YOUR NAME";
  String cardNumber = "**** **** **** ****";
  String expiryDate = "MM/YY";
  String cvv = "***";

  final _formKey = GlobalKey<FormState>();
  final cardNameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  bool isFront = true;
  final FocusNode cvvFocusNode = FocusNode();

  /// IntState ==>
  @override
  void initState() {
    super.initState();

    if (widget.paymentMethod != null) {
      cardNameController.text = widget.paymentMethod!.cardName;
      cardNumberController.text = widget.paymentMethod!.cardNumber;
      expiryDateController.text = widget.paymentMethod!.expiryDate;
      cvvController.text = widget.paymentMethod!.cvv;
    }

    cvvFocusNode.addListener(() {
      setState(() {
        isFront = !cvvFocusNode.hasFocus;
      });
    });

    cardNameController.addListener(() {
      setState(() {
        cardName = cardNameController.text;
      });
    });
    cardNumberController.addListener(() {
      setState(() {
        cardNumber = cardNumberController.text.isEmpty
            ? "**** **** **** ****"
            : cardNumberController.text;
      });
    });

    expiryDateController.addListener(() {
      setState(() {
        expiryDate = expiryDateController.text.isEmpty
            ? "MM/YY"
            : expiryDateController.text;
      });
    });

    cvvController.addListener(() {
      setState(() {
        cvv = cvvController.text.isEmpty ? "***" : cvvController.text;
      });
    });
  }

  @override
  void dispose() {
    cardNameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    cvvFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: CustomAppBar(isBlack: false),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: SizedBox(
                width: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Gap(20),
                      CustomHeader(title: "Payment method", isBlack: true),
                      Gap(20),

                      /// Card Animation And Card Flip
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isFront = !isFront;
                          });
                        },
                        child: TweenAnimationBuilder(
                          duration: const Duration(milliseconds: 600),
                          tween: Tween<double>(begin: 0, end: isFront ? 0 : pi),
                          builder: (context, double value, child) {
                            return Transform(
                              alignment: Alignment.center,
                              transform: Matrix4.identity()
                                ..setEntry(3, 2, 0.001)
                                ..rotateY(value),
                              child: value <= pi / 2
                                  ? FrontCard(
                                      cardName: cardName,
                                      cardNumber: cardNumber,
                                      expiryDate: expiryDate,
                                    )
                                  : Transform(
                                      alignment: Alignment.center,
                                      transform: Matrix4.identity()
                                        ..rotateY(pi),
                                      child: BackCard(cvv: cvv),
                                    ),
                            );
                          },
                        ),
                      ),
                      Gap(30),

                      /// Form Input Fields
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              CustomTextField(
                                controller: cardNameController,
                                fieldName: "Name on Card",
                                maxLength: 25,
                                keyboardType: TextInputType.text,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Name is required";
                                  }

                                  if (value.trim().length < 3) {
                                    return "Enter a valid name";
                                  }

                                  if (!RegExp(
                                    r"^[a-zA-Z\s'-]+$",
                                  ).hasMatch(value.trim())) {
                                    return "Name can only contain letters";
                                  }

                                  return null;
                                },
                              ),
                              Gap(15),
                              CustomTextField(
                                controller: cardNumberController,
                                fieldName: "card number",
                                maxLength: 19,
                                keyboardType: TextInputType.number,
                                inputFormater: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  CardNumberInputFormatter(),
                                ],
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "Card number is required";
                                  }

                                  final cardNumber = value.replaceAll(' ', '');

                                  if (cardNumber.length < 15 ||
                                      cardNumber.length > 19) {
                                    return "Enter a valid card number";
                                  }

                                  return null;
                                },
                              ),
                              Gap(15),
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomTextField(
                                      controller: expiryDateController,
                                      fieldName: "expiry date",
                                      maxLength: 5,
                                      keyboardType: TextInputType.datetime,
                                      inputFormater: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        CardDateInputFormatter(),
                                      ],
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "Expiry date is required";
                                        }

                                        if (!RegExp(
                                          r'^(0[1-9]|1[0-2])\/\d{2}$',
                                        ).hasMatch(value)) {
                                          return "Invalid date";
                                        }

                                        return null;
                                      },
                                    ),
                                  ),
                                  Gap(20),
                                  Expanded(
                                    child: CustomTextField(
                                      controller: cvvController,
                                      fieldName: "CVV",
                                      focusNode: cvvFocusNode,
                                      maxLength: 3,
                                      keyboardType: TextInputType.number,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return "CVV is required";
                                        }

                                        if (value.length < 3 ||
                                            value.length > 4) {
                                          return "CVV must be 3 or 4 digits";
                                        }

                                        return null;
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Spacer(),

            /// Sen Card Data To Placeorder Page
            GestureDetector(
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  final card = CardModel(
                    cardNumber: cardNumberController.text.replaceAll(" ", ""),
                    expiryDate: expiryDateController.text.trim(),
                    cvv: cvvController.text.trim(),
                    cardName: cardNameController.text.trim(),
                    cardType: cardNumberController.text.startsWith("4")
                        ? "assets/svgs/visa.svg"
                        : ((cardNumberController.text.length >= 2 &&
                                  int.tryParse(
                                        cardNumberController.text.substring(
                                          0,
                                          2,
                                        ),
                                      ) !=
                                      null &&
                                  int.parse(
                                        cardNumberController.text.substring(
                                          0,
                                          2,
                                        ),
                                      ) >=
                                      51 &&
                                  int.parse(
                                        cardNumberController.text.substring(
                                          0,
                                          2,
                                        ),
                                      ) <=
                                      55) ||
                              (cardNumberController.text.length >= 4 &&
                                  int.tryParse(
                                        cardNumberController.text.substring(
                                          0,
                                          4,
                                        ),
                                      ) !=
                                      null &&
                                  int.parse(
                                        cardNumberController.text.substring(
                                          0,
                                          4,
                                        ),
                                      ) >=
                                      2221 &&
                                  int.parse(
                                        cardNumberController.text.substring(
                                          0,
                                          4,
                                        ),
                                      ) <=
                                      2720))
                        ? "assets/svgs/Mastercard.svg"
                        : "",
                  );
                  Navigator.pop(context, card);
                }
              },
              child: CustomFooter(title: "Add card", isIcon: false),
            ),
          ],
        ),
      ),
    );
  }
}
