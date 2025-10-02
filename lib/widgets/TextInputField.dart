import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class TextInputField extends StatelessWidget {
  const TextInputField({
    Key? key,
    this.controller,
    this.labelText,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.validator,
    this.isObscure = false,
    this.readOnly = false,
    this.onChanged,
    this.width,
    this.height,
    this.hintText,
    this.onPressed,
    this.suffixIcon,
    this.focusNode,
    this.ontap,
    this.labelStyle,
    this.hintStyle,
    this.textStyle,
    this.borderRadius =4 ,
    this.suffixConstraints,
    this.contentPadding,
    this.containerColor,
    this.borderside,
    this.minLines,
    this.maxLines,
    this.maxLength,
    this.textSize,
  }) : super(key: key);

  final TextEditingController? controller;
  final String? labelText;
  final IconData? icon;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(dynamic value)? validator;
  final bool isObscure;
  final bool readOnly;
  final Widget? suffixIcon;
  final ValueChanged<String>? onChanged;
  final Function? onPressed;
  final void  Function()? ontap;
  final double? width;
  final double? height;
  final String? hintText;
  final FocusNode? focusNode;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final double? borderRadius;
  final BoxConstraints? suffixConstraints;
  final EdgeInsetsGeometry? contentPadding;
  final Color? containerColor;
  final BorderSide? borderside;
  final int? minLines;
  final int? maxLines;
  final int? maxLength;
  final double? textSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius!),
        color: containerColor,
      ),
      padding: EdgeInsets.all(4),
      width: width,
      height: height,
      child: TextFormField(
        textAlign: TextAlign.left,
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        validator: validator,
        onChanged: onChanged,
        onTap: ontap,
        obscureText: isObscure,
        readOnly: readOnly,
        focusNode: focusNode,
        minLines: minLines,
        maxLines: maxLines,
        maxLength: maxLength,
        cursorColor: Colors.black,
        style: textStyle ?? GoogleFonts.outfit(
          fontSize: textSize ?? 15,
          color: Colors.black,),
        decoration: InputDecoration(
          isDense: true,
          //isCollapsed: true,
          errorStyle:  GoogleFonts.outfit(height: 1, color: Colors.black),
          labelText: labelText,
          hintText: hintText,
          suffixIcon: suffixIcon,
          suffixIconConstraints: suffixConstraints,
          contentPadding: contentPadding,
          // fillColor: Colors.grey[200],
          // filled: true,
          //focusColor: Colors.amber,
          labelStyle: labelStyle ?? GoogleFonts.outfit(
            fontSize: textSize ?? 15,
            color: Colors.black87,
          ),
          hintStyle: hintStyle ?? GoogleFonts.outfit(
            fontSize: textSize ?? 15,
            color: Colors.black87,
          ),
          border:OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius!),
              borderSide: borderside ?? BorderSide.none
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
            borderSide: BorderSide(
              color: Colors.black,width: 1
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
            borderSide: borderside ?? BorderSide.none
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius!),
            borderSide: borderside ?? BorderSide.none
          ),
        ),
      ),
    );
  }
}
