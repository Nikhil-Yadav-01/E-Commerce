import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';

class TShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: RColors.shadowColor,
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );
  static final horizontalProductShadow = BoxShadow(
    color: RColors.shadowColor,
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );
}
