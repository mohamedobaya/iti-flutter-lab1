import 'package:flutter/material.dart';
import 'package:mohamed_obaya_lab1/presentation/resources/app_color.dart';
import 'package:mohamed_obaya_lab1/presentation/resources/app_style.dart';

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({super.key, required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        alignment: Alignment.center,
        width: 305,
        height: 58,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          color: AppColor.primary,
        ),
        child: Text(label, style: AppStyle.buttonText),
      ),
    );
  }
}
