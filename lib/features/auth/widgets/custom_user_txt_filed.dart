import 'package:flutter/material.dart';

class CustomUserTxtFiled extends StatelessWidget {
  const CustomUserTxtFiled({super.key, required this.label, required this.controller});
  
  final String label;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
       controller:  controller,
        cursorColor: Colors.white,
         style: TextStyle(color: Colors.white),
         decoration: InputDecoration(
          labelText: label,
   
           labelStyle: TextStyle(color: Colors.white,),
           enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
             borderSide: BorderSide(color: Colors.white)
      ),
          focusedBorder: OutlineInputBorder(
    
            borderSide: BorderSide(color: Colors.white)

      ),
      
       ),
       
     );
  }
}