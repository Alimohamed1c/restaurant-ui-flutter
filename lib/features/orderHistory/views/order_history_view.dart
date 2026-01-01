import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_buttom..dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OrderHistoryView extends StatelessWidget {
  const OrderHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(
        toolbarHeight: 4,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 110, top: 20),

          itemCount: 3,
          itemBuilder: (context, i) {
            return Card(
              color: Colors.white,
            child: Padding(
               padding: const EdgeInsets.symmetric(horizontal: 20, vertical:15),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     Image.asset("images/download__4_-removebg-preview.png", width: 100),
                    
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  
                       CustomText(text: "Hamburger", weight: FontWeight.bold),
                         CustomText(text: "Qty: x3"),
                             CustomText(text: "Price :  15\$", weight: FontWeight.bold),
                  
                  
                  ],)
                  
                  
                  ],),

           Gap(20),

                      CustomButtom(
                        text: "Order Again",
                        white: double.infinity,
                         color: Colors.grey.shade400,
                      
                      
                      ),
                  
                ],
              ),

            ),


            );
          },
        ),
      ),
    );
  }
}