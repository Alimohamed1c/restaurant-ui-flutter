
import 'package:electronics_store/features/home/widgets/card_item.dart';
import 'package:electronics_store/features/home/widgets/category_home.dart';
import 'package:electronics_store/features/home/widgets/search_field.dart';
import 'package:electronics_store/features/product/views/product_details_view.dart';
import 'package:electronics_store/shared/bord_cliprrect.dart';

import 'package:electronics_store/shared/logo.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List category = ['All', 'Combo', 'Sliders', 'Calssic'];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: CustomScrollView(
          slivers: [

            SliverAppBar(
  elevation: 0,
  backgroundColor: Colors.white,
  automaticallyImplyLeading: false,
  pinned: true,
scrolledUnderElevation: 0,
toolbarHeight: 170,

  expandedHeight: 70, // مهم عشان الصورة متتقصش

  flexibleSpace: SafeArea(
    bottom: false,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        children: [
          Row(
            children: [
              Logo(),
              Spacer(),
              BordCliprrect(),
            ],
          ),
      SearchField(),
        ],
      ),
    ),
  ),
),



            //   Appar
            SliverToBoxAdapter(
            
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25 ,vertical: 23),
                child: Column(
                  children: [
                    Gap(10),
                  
                  

               
                    Gap(20),
                    
                 FoodCategory(selectedIndex: selectedIndex, category: category),

                    Gap(10),
                  ],
                ),
              ),
            ),

            //GridView

            SliverPadding(padding: EdgeInsets.symmetric(horizontal: 10)),
            SliverGrid(
               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                 mainAxisExtent: 240,
                childAspectRatio: 0.72,
              ),
              delegate: SliverChildBuilderDelegate(childCount: 20, (context, i) {
                return GestureDetector(
                   onTap:(){
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ProductDetailsView()
                        
                    ));
                   } ,
                  child: Padding(
                    padding: const EdgeInsets.all(7.0),
                    child: CardItem(
                      image: "images/download__4_-removebg-preview.png",
                      text: "Chessburger",
                      desc: "Wendy's Burger",
                      rate: "4.9",
                    ),
                  ),
                );
              }),
             
            ),
          ],
        ),
      ),
    );
  }
}
