import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({super.key, required this.text, this.onTap, this.white,  this.color, this.height});

  final String text;
  final Function()? onTap;
  final double? white;
  final double? height;
  final Color ? color ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      
      onTap: onTap,
      child: Container(
        width: white,
        height: height ??45,
        decoration: BoxDecoration(
          color: color ?? AppColors.primary ,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),

        child: Center(
          child: CustomText(
            text: text,
            color: Colors.white,
            weight: FontWeight.w500,
            size: 17,
          ),
        ),
      ),
    );
  }
}
