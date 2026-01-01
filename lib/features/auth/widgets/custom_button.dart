import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';

class CustomAuthbtn extends StatelessWidget {
  const CustomAuthbtn({super.key, this.onTap, required this.text, this.color, this.textcolor, this.borcolor});
  final Function() ? onTap;
  final String text;
 final Color ? color ;
  final Color ? textcolor ;
    final Color ? borcolor ;
  @override
  Widget build(BuildContext context) {
    

    return GestureDetector(
                      onTap: onTap,
                        
                      child: Container(
                        decoration: BoxDecoration(
                          color: color ?? Colors.white,
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: borcolor?? Colors.white
                          )
                        ),
                        height: 55,
                        width: double.infinity,
            
                        child: Center(
                          child: CustomText(
                            text: text,
                            color: textcolor?? AppColors.primary,
                            size: 15,
                            weight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
            
  }
}