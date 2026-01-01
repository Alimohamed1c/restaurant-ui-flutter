import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/features/cart/widgets/cart_itmem.dart';
import 'package:electronics_store/features/checkout/views/checkout_view.dart';
import 'package:electronics_store/shared/custom_buttom..dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:gap/gap.dart';

class CartView extends StatefulWidget {
  const CartView({super.key});

  @override
  State<CartView> createState() => _CartViewState();
}

class _CartViewState extends State<CartView> {
  List items = [
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "Classic Beef Burger",
      "count": 0,
      "desc": "Juicy beef patty",
    },
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "Cheese Lover Burger",
      "count": 1,
      "desc": "Rich melted cheese",
    },
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "Spicy Fire Burger",
      "count": 1,
      "desc": "Hot spicy flavor",
    },
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "BBQ Smash Burger",
      "count": 1,
      "desc": "Smoky BBQ taste",
    },
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "Double Stack Burger",
      "count": 1,
      "desc": "Double beef layers",
    },
    {
      "image": "images/download__4_-removebg-preview.png",
      "title": "Grilled Chicken Burger",
      "count": 1,
      "desc": "Crispy fried chicken",
    },
  ];

  void onAdd(int i) {
    setState(() {
      items[i]['count']++;
    });
  }

  void onMin(int i) {
    setState(() {
      if (items[i]['count'] > 0) {
        items[i]['count']--;
      }
    });
  }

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
          padding: const EdgeInsets.only(bottom: 150, top: 20),

          itemCount: items.length,
          itemBuilder: (context, i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: CartItmem(
                images: items[i]['image'],
                number: items[i]['count'],
                text: items[i]['title'],
                desc: items[i]['desc'],
                onAdd: () => onAdd(i),
                onMin: () => onMin(i),
              ),
            );
          },
        ),
      ),

      bottomSheet: Container(
        
        decoration: BoxDecoration(

          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 15,
              offset: Offset(0, 1)
            )
          ],
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),

        height: 85,

        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CustomText(text: "Total", size: 20, weight: FontWeight.w700),
                  CustomText(text: "\$ 19.9", size: 25),
                ],
              ),
               CustomButtom(text: "Checkout", onTap: () {

                Navigator.push(context,MaterialPageRoute(builder: (_){
                
                return CheckoutView();

                }));
               }),
            ],
          ),
        ),
      ),
    );
  }
}
