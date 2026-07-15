import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:luxury/models/address_model.dart';
import 'package:luxury/widgets/custom_app_bar.dart';
import 'package:luxury/widgets/custom_footer.dart';
import 'package:luxury/widgets/custom_header.dart';
import 'package:luxury/widgets/custom_text_field.dart';

class AddAdressPage extends StatefulWidget {
  const AddAdressPage({super.key, this.shippingAddress});
  final AddressModel? shippingAddress;
  @override
  State<AddAdressPage> createState() => _AddAdressPageState();
}

class _AddAdressPageState extends State<AddAdressPage> {
  final _formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipCodeController = TextEditingController();
  final phoneNumberController = TextEditingController();

  @override
  void initState() {
    if (widget.shippingAddress != null) {
      firstNameController.text = widget.shippingAddress!.firstName;
      lastNameController.text = widget.shippingAddress!.lastName;
      addressController.text = widget.shippingAddress!.address;
      cityController.text = widget.shippingAddress!.city;
      stateController.text = widget.shippingAddress!.state;
      zipCodeController.text = widget.shippingAddress!.zipCode;
      phoneNumberController.text = widget.shippingAddress!.phoneNumber;
    }
    super.initState();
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
                      CustomHeader(title: "Add shipping adress", isBlack: true),
                      Gap(20),

                      /// Form Fields
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextField(
                                    controller: firstNameController,
                                    fieldName: "First Name",
                                    maxLength: 15,
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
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
                                ),
                                Gap(15),
                                Expanded(
                                  child: CustomTextField(
                                    controller: lastNameController,
                                    fieldName: "Last Name",
                                    maxLength: 15,
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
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
                                ),
                              ],
                            ),
                            Gap(20),
                            CustomTextField(
                              controller: addressController,
                              fieldName: "Address",
                              maxLength: 35,
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Name is required";
                                }

                                if (value.trim().length < 5) {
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
                            Gap(20),
                            CustomTextField(
                              controller: cityController,
                              fieldName: "City",
                              maxLength: 15,
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Name is required";
                                }

                                if (value.trim().length < 5) {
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
                            Gap(20),
                            Row(
                              children: [
                                Expanded(
                                  child: CustomTextField(
                                    controller: stateController,
                                    fieldName: "State",
                                    maxLength: 18,
                                    keyboardType: TextInputType.text,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return "Name is required";
                                      }

                                      if (value.trim().length < 4) {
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
                                ),
                                Gap(15),
                                Expanded(
                                  child: CustomTextField(
                                    controller: zipCodeController,
                                    fieldName: "ZIP Code",
                                    maxLength: 5,
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "ZIP code is required";
                                      }

                                      if (value.length != 5) {
                                        return "ZIP code must be 5 digits";
                                      }

                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                            Gap(20),
                            CustomTextField(
                              controller: phoneNumberController,
                              fieldName: "Phone Number",
                              maxLength: 11,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "Phone number is required";
                                }

                                final phone = value.replaceAll(
                                  RegExp(r'\D'),
                                  '',
                                );

                                if (phone.length <= 10 || phone.length > 15) {
                                  return "Enter a valid phone number";
                                }

                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Spacer(),

            /// Send Data To Placeorder Page
            GestureDetector(
              onTap: () {
                if (_formKey.currentState!.validate()) {
                  final address = AddressModel(
                    firstName: firstNameController.text.trim(),
                    lastName: lastNameController.text.trim(),
                    address: addressController.text.trim(),
                    city: cityController.text.trim(),
                    state: stateController.text.trim(),
                    zipCode: zipCodeController.text.trim(),
                    phoneNumber: phoneNumberController.text.trim(),
                  );
                  Navigator.pop(context, address);
                }
              },
              child: CustomFooter(title: "Add now", isIcon: false),
            ),
          ],
        ),
      ),
    );
  }
}
