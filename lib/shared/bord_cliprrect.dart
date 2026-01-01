import 'package:flutter/material.dart';

class BordCliprrect extends StatelessWidget {
  const BordCliprrect({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(60), // نص العرض/الارتفاع
          child: Container(
            width: 60,
            height: 60,
            child: Image.asset(
              "images/GitHub__headpic.jpg",
              fit: BoxFit.cover,
            ),
          ),
        ),
      ],
    );
  }
}