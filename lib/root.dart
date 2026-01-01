import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/features/auth/view/profile_view.dart';
import 'package:electronics_store/features/cart/views/cart_view.dart';
import 'package:electronics_store/features/home/views/home_views.dart';
import 'package:electronics_store/features/orderHistory/views/order_history_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Root extends StatefulWidget {
   Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
   PageController controller =PageController();
 
 late List<Widget>screens ;
 int currentScreen=0;

 
 @override
  void initState() {
   screens =[
    HomeView(),
CartView(),
OrderHistoryView(),
ProfileView(),
   ];
   controller =PageController(initialPage: currentScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
 body: PageView(
   controller: controller,
   children:screens,
    physics: NeverScrollableScrollPhysics(),
 ),

 bottomNavigationBar: Container(
  padding: EdgeInsets.all(10),
  decoration: BoxDecoration(
    color:AppColors.primary  ,
    borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30)
    ),
  ),
   child: BottomNavigationBar(
   elevation: 0,
   backgroundColor:AppColors.primary ,
   type: BottomNavigationBarType.fixed,
   selectedItemColor: Colors.white,
   selectedFontSize: 20,
   unselectedFontSize: 15,
   currentIndex: currentScreen,
    onTap: (i){

setState(() {
  currentScreen =i;

});
controller.jumpToPage(currentScreen);
    },

    items: [
      BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_rounded),
                label: "Card",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_restaurant_sharp),
                label: "Order",
              ),
               BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.profile_circled),
                label: "profile",
              ),
   
   ]),
 ),


    );
  }
}