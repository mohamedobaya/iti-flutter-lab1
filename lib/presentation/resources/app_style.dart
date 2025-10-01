import 'package:flutter/material.dart';

import 'app_color.dart';

class AppStyle {
  AppStyle._();
  static const TextStyle skip = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColor.primary
  );

  static const TextStyle headline = TextStyle(
      fontSize: 31,
      fontWeight: FontWeight.w700,
      color: AppColor.headline
  );

  static const TextStyle text = TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w400,
      color: AppColor.text
  );

  static const TextStyle buttonText = TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.bold,
      color: AppColor.background
  );
}