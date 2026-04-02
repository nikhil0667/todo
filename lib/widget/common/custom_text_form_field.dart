import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/constant/app_fonts.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int? maxLength;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final List<String>? autofillHints;
  final Color? hintColor;
  final IconData? prefixIcon;
  final int? maxLines;
  final IconData? suffixIcon;
  final void Function()? onTap;
  final bool? readOnly;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.onTap,
    this.suffixIcon,
    this.prefixIcon,
    this.inputFormatters,
    this.hintColor,
    this.maxLength,
    this.validator,
    this.keyboardType,
    this.autofillHints,
    this.maxLines,
    this.readOnly,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      autofillHints: autofillHints,
      keyboardType: keyboardType,
      textCapitalization: TextCapitalization.sentences,
      maxLength: maxLength,
      style: const TextStyle(fontFamily: AppFonts.myriadPro),
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      maxLines: maxLines ?? 1,
      readOnly: readOnly ?? false,
      inputFormatters: inputFormatters ?? [],
      decoration: InputDecoration(
        hintText: hintText,

        hintStyle: TextStyle(color: hintColor ?? Colors.grey),
        prefixIcon: prefixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsGeometry.only(left: 8.0),
                child: Icon(prefixIcon, size: 20.r),
              ),
        suffixIcon: suffixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsGeometry.only(right: 8.0),
                child: Icon(suffixIcon, size: 20.r),
              ),
        prefixIconColor: Colors.black,
        suffixIconColor: Colors.black,
        counterText: "",

        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(10),
        ),
        focusColor: Colors.grey,
      ),
      cursorColor: Colors.grey,
    );
  }
}
