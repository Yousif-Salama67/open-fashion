import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:luxury/core/app_colors.dart';
import 'package:recase/recase.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.controller,
    required this.fieldName,
    this.focusNode,
    required this.maxLength,
    required this.keyboardType,
    this.inputFormater, required this.validator,
  });
  // ignore: strict_top_level_inference, prefer_typing_uninitialized_variables
  final controller;
  final String fieldName;
  final int maxLength;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormater;
  final FormFieldValidator validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      maxLength: maxLength,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: fieldName.titleCase,
        focusColor: AppColors.primary,
        labelStyle: TextStyle(
          color: Color(0xff979797),
          fontSize: 18,
          letterSpacing: 1,
          fontWeight: FontWeight.w400,
          fontFamily: "TenorSans",
        ),
        floatingLabelStyle: TextStyle(
          color: AppColors.primary,
          fontSize: 18,
          fontFamily: "TenorSans",
        ),

        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xffD4d4d4)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 2),
        ),
      ),
      validator: validator,
      inputFormatters: inputFormater,
    );
  }
}