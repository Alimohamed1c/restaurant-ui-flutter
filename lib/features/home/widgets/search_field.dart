import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return  Material(
                      elevation: 5,
                      shadowColor: const Color.fromARGB(255, 94, 197, 97),
                      borderRadius: BorderRadius.circular(15),
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search), // أيقونة البحث
                          hintText: "Search", // نص إرشادي
                          border: InputBorder.none,
                          fillColor: Colors.white,
                          filled: true,

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(color: AppColors.primary),
                          ),
                        ),
                      ),
                    );
  }
}