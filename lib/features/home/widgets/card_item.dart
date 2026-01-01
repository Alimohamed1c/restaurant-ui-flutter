import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
    required this.image,
    required this.text,
    required this.desc,
    required this.rate,
  });

  final String image, text, desc, rate;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 120,
              fit: BoxFit.contain,
            ),
            Gap(8),
            CustomText(
              text: text,
              weight: FontWeight.bold,
            ),
            CustomText(
              text: desc,
              size: 12,
              color: Colors.grey,
            ),
            Gap(6),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(Icons.star_half_outlined, color: Colors.amber, size: 21),
                Gap(4),
                CustomText(text: rate),
                Spacer(),
                Icon(CupertinoIcons.heart_fill,color: AppColors.primary,)
              ],
            ),
          ],
        ),
      ),
    );
  }
}
