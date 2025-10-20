// Enhanced Reusable TextField Widget
import 'package:e_commerce/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';

class RTextField extends StatefulWidget {
  final IconData? prefixIcon;
  final String hintText;
  final String? labelText;
  final bool isPassword;
  final bool obscureText;
  final TextEditingController? controller;
  final void Function()? onSuffixPressed;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final int maxLines;
  final bool enabled;

  const RTextField({
    super.key,
    this.prefixIcon,
    required this.hintText,
    this.labelText,
    this.isPassword = false,
    this.onSuffixPressed,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.enabled = true,
  });

  @override
  State<RTextField> createState() => _RTextFieldState();
}

class _RTextFieldState extends State<RTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = RHelperFunctions.isDarkMode(context);

    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _obscureText,
      keyboardType: widget.keyboardType,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      enabled: widget.enabled,
      style: TextStyle(
        color: isDark ? RColors.onPrimaryDark : RColors.onPrimaryLight,
        fontSize: 14,
      ),
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        labelStyle: TextStyle(
          color: isDark ? RColors.onMutedDark : RColors.onMutedLight,
          fontSize: 14,
        ),
        hintStyle: TextStyle(
          color: isDark ? RColors.onMutedDark : RColors.onMutedLight,
          fontSize: 14,
        ),
        prefixIcon: widget.prefixIcon != null
            ? Icon(
                widget.prefixIcon,
                color: isDark ? RColors.onMutedDark : RColors.onMutedLight,
                size: 20,
              )
            : null,
        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => setState(() => _obscureText = !_obscureText),
                icon: Icon(
                  _obscureText ? Iconsax.eye_slash : Iconsax.eye,
                  color: isDark
                      ? RColors.onMutedDark
                      : RColors.onMutedLight,
                  size: 20,
                ),
              )
            : null,
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
