import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CartItmem extends StatelessWidget {
  const CartItmem({
    super.key,
    required this.images,
    required this.number,
    required this.text,
    required this.desc,
    this.onAdd,
    this.onMin,
    this.onRemove,
  });
  final String images, text, desc;
  final int number;

  final Function()? onAdd;
  final Function()? onMin;
  final Function()? onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Image.asset(images, width: 150)),
                CustomText(text: text, weight: FontWeight.bold),

                CustomText(text: desc),
              ],
            ),

            Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: onAdd,
                      child: CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Icon(CupertinoIcons.add, color: Colors.white),
                      ),
                    ),

                    Gap(20),

                    CustomText(
                      text: number.toString(),
                      weight: FontWeight.w500,
                      size: 20,
                    ),

                    Gap(20),

                    GestureDetector(
                      onTap: onMin,
                      child: CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Icon(CupertinoIcons.minus, color: Colors.white),
                      ),
                    ),
                  ],
                ),

                Gap(10),

                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    width: 100,
                    height: 45,
                    child: Center(
                      child: CustomText(text: "Remove", color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
