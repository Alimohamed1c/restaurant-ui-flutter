import 'dart:ffi';

import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatefulWidget {
  const CustomTextfield({super.key, required this.hint, required this.inaPassword, required this.controller});
  final String hint;
  final bool inaPassword;
  
  final TextEditingController  controller;

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  late bool _obscureText ;
  @override
  void initState() {
    _obscureText =widget.inaPassword;
    super.initState();
  }
  @override

void _toggLaPassword(){
setState(() {
  _obscureText = !_obscureText;
});
}

  Widget build(BuildContext context) {
    return   TextFormField(
                controller: widget.controller,
                 validator: (v){
                  if (v == null ||  v.isEmpty) {
                    return "plesse fill ${widget.hint}";
                    
                  }
                  null;
                 },
                  obscureText: _obscureText,
                  decoration: InputDecoration(
                    suffixIcon:
                    widget.inaPassword? GestureDetector( onTap: _toggLaPassword,child: Icon(CupertinoIcons.eye,color: AppColors.primary,)):null,
                    
                     
                    enabledBorder: OutlineInputBorder(
                       borderSide: BorderSide(color: AppColors.primary ),),
                    focusedBorder: OutlineInputBorder(
                       borderSide: BorderSide(color: AppColors.primary),),
                       hintText: widget.hint,
                       hintStyle: TextStyle(color: AppColors.primary),
                       fillColor:Colors.white ,
                       filled: true,
                        
                  ),

                  
                 );
  }
}