import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color backgroundColor;
  final double height;
  final double width;
  final TextStyle? textStyle;

  const CustomButton({
    super.key,
    required this.label,
    required this.onTap,
    this.backgroundColor = const Color(0xFF0D47A1), // Vx.blue900
    this.height = 45,
    this.width = 160,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Align(
        alignment: Alignment.center,
        child: Container(
          alignment: Alignment.center,
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            style: textStyle ??
                const TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ).p(8),
      ),
    );
  }
}
