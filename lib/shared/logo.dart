import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return  
       Column(
         children: [
           Padding(
             padding: const EdgeInsets.all(8),
             child: Image.asset("images/logo2o.png",height: 90,width:200,),
             
             
           ),
            /*Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomText(
                                  text: "Delicious food",
                                  color: AppColors.primary,
                                  size: 15,
                                  weight: FontWeight.bold,
                                ),
                              ],
                            ),*/
         ],
       )
    
    ;
  }
}