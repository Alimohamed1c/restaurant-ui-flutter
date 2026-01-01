
import 'package:electronics_store/features/product/views/spicy_slider.dart';
import 'package:electronics_store/features/product/views/topping_card.dart';
import 'package:electronics_store/shared/custom_buttom..dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {


  List items = [
    {
      "image": "images/Tomato Ketchup in a White Bowl.jpg",
      "title": "Classicr",
      
    },
    {
      "image": "images/Hais.jpg",
      "title": "Cheese ",
     
    },
    {
      "image": "images/Pickles.jpg",
      "title": "Spicy ",
      
    },
    {
      "image": "images/Onion.jpg",
      "title": "BBQ",
      
    },
    {
      "image": "images/tttttttt1gt.jpg",
      "title": "Double",
      
    },
    
  ];

  double value =0.5;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   appBar: AppBar(
    backgroundColor: Colors.white,
    leading: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Icon(Icons.arrow_back)),
   ),



   body: Padding(
     padding: const EdgeInsets.symmetric(horizontal: 5),
     child: SingleChildScrollView(
       child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
       
            SpicySlider(value: value,
       
             onChanged: (n) => setState(() { value = n; }),
              
          
              
            ),
           
       
           Gap(20),
       
       Container(
        padding: EdgeInsets.all(10),
        child: CustomText(text: "Toppings",size: 20,weight: FontWeight.w500,)),
       
       //Gap(10),
       
       
       SingleChildScrollView(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
         child: Row(
          
          children:List.generate(items.length,(index){
          return  ProductCard(title: items[index]['title'], imagePath: items[index]['image'], onAdd: (){});
         }),
         
         
         ),
       ),
       Gap(10),

        Container(
        padding: EdgeInsets.all(10),
        child: CustomText(text: "Side Options",size: 20,weight: FontWeight.w500,)),
       
       SingleChildScrollView(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
         child: Row(
          
          children:List.generate(5,(index){
          return  ProductCard(title: items[index]['title'], imagePath: items[index]['image'], onAdd: (){});
         }),
         
         
         ),
       ),
           
      


         Gap(100),
       
       ],),

      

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
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),

        height: 90,

        child: Padding(
          padding: const EdgeInsets.all(9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  CustomText(text: "Total", size: 20, weight: FontWeight.w700),
                  CustomText(text: "\$ 19.9", size: 22),
                ],
              ),
               CustomButtom(text: "Add To Card", onTap: () {
                          
            

               }),
            ],
          ),
        ),
      ),









    );
  }
}