import'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/extension/extension.dart';
import '../../utils/style_utils.dart';
import 'custom_text.dart';
import 'package:get/get.dart';
class CommonTextFormField extends StatelessWidget {
  const CommonTextFormField({
    super.key,
    required this.title,
    required this.hintText,
    this.suffix,
    this.circleRadius = 6,
    this.fixHeight = false,
    this.showText = false,
    this.maxLines = 1,
    this.enabled = true,
    this.validator,
    this.borderColor = true,
    this.isTitle = true,
    this.isNumber = false,
    this.validate = true,
    this.prefix,
    this.onTapped,
    this.onSubmitted,
    this.controller,
    this.fillColor,
  });
  final String title;
  final String hintText;
  final Widget? suffix;
  final Widget? prefix;
  final bool showText;
  final double circleRadius;
  final String? Function(String?)? validator;
  final bool borderColor;
  final Color? fillColor;
  final int maxLines;
  final bool enabled;
  final bool isTitle;
  final bool isNumber;
  final bool fixHeight;
  final TextEditingController? controller;
  final Function()? onTapped;
  final Function()? onSubmitted;
  final bool validate;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isTitle)
          Row(
            children: [
              CustomText.mediumText(
                title: title,
                fontSize: 14,
                isCenter: false,
              ),
              3.sizedBoxWidth,
              if (validate)
                CustomText.boldText(
                  title: "*",
                  fontSize: 12,
                ),
            ],
          ),
        SizedBox(height: isTitle ? 6 : 0),
        GestureDetector(
          onTap: onTapped,
          child: TextFormField(
            controller: controller,
            obscureText: showText,
            maxLines: maxLines,
            validator: (value) {
              if (validate) {
                if (value == null || value.isEmpty) {
                  return "${title.replaceAll("*", "")} is required";
                }else if(validator!=null){
                  return validator?.call(value);
                }
              }else if (validator != null && value?.trim()!="") {
                return validator?.call(value);
              }
              return null;
            },
            inputFormatters: [
              isNumber
                  ? FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d*'))
                  : FilteringTextInputFormatter.deny(RegExp(r'^\s')),
            ],
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: AppTextStyle.mediumTS.copyWith(
              fontSize: 16,
            ),
            decoration: InputDecoration(
              suffixIcon: suffix,
              prefixIcon: prefix,
              enabled: enabled,
              errorMaxLines: 5,
              constraints: BoxConstraints(
                maxHeight: fixHeight ? 55 : double.infinity,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 5,
              ),
              filled: true,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(circleRadius)),
              ),
              border: OutlineInputBorder(
                borderSide: borderColor
                    ? BorderSide(color: Colors.grey.shade500, width: 1)
                    : BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(circleRadius)),
              ),
              hintText: hintText,
            ),
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus?.unfocus();
            },
            onFieldSubmitted: (_) {
              if (onSubmitted != null) {
                onSubmitted!();
              }
            },
          ),
        ),
        5.sizedBoxHeight,
      ],
    );
  }
}
