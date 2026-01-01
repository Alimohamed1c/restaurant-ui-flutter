import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';

class SpicySlider extends StatefulWidget {
   SpicySlider({super.key, required this.onChanged, required this.value});
  double value;
  final ValueChanged<double> onChanged;

  @override
  State<SpicySlider> createState() => _SpicySliderState();
}

class _SpicySliderState extends State<SpicySlider> {
  @override
  Widget build(BuildContext context) {
    return Row(children: [
        Image.asset("images/p11review.png",height: 225,),
        Column(
          children: [
            CustomText(text: "sandwich with a cooked ,\n often topped  tomato\n onion, pickles,  "),
            Slider(
              //max: 0,
              //min: 1,
              value:widget.value, 
            
            onChanged: widget.onChanged,
            
            inactiveColor: Colors.grey.shade300,
            activeColor: AppColors.primary,
            ),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
              children: [
                Image.asset("images/hot_313136-removebg-preview.png",height: 35,width: 35,)

            ],)
            
            
          ],
        )
       ],);
     
  }
}