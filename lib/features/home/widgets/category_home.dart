import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';

class FoodCategory extends StatefulWidget {
   FoodCategory({super.key, required this.selectedIndex, required this.category});
   int selectedIndex;
  final List category;

  @override
  State<FoodCategory> createState() => _FoodCategoryState();
}

class _FoodCategoryState extends State<FoodCategory> {
  late int selectedIndex;
  @override
  void initState() {
    
    selectedIndex = widget.selectedIndex;
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return 
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(widget.category.length, (i) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                               selectedIndex = i;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(right: 8, left: 1),
                              decoration: BoxDecoration(
                                color:selectedIndex == i
                                    ? AppColors.primary
                                    : Color(0xffF3F4F6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 15,
                              ),
                              child: CustomText(
                                text:widget.category[i],
                                weight: FontWeight.w600,
                                color: selectedIndex == i
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          );
                        }),
                      ),
                    );
  }
}