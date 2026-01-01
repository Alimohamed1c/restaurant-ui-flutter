
import 'package:electronics_store/features/checkout/widgets/order_details_widet.dart';

import 'package:electronics_store/shared/custom_buttom..dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CheckoutView extends StatefulWidget {
  const CheckoutView({super.key});

  @override
  State<CheckoutView> createState() => _CheckoutViewState();
}

class _CheckoutViewState extends State<CheckoutView> {
 String selecttedMathod ='cash';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
    backgroundColor:Colors.white,
    leading: GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Icon(Icons.arrow_back)),
   ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListView(
         // crossAxisAlignment: CrossAxisAlignment.start,
          padding: EdgeInsets.only(top: 5,bottom: 120),
          children: [
          CustomText(text: 'Order summary',size: 20,weight: FontWeight.w700,),
           

           Gap(10),
           
          OrderDetailsWidet(order: "20", taxes:"10.5", fees:"5.5", total: "100"),

            Gap(70),
            CustomText(text: 'Payment methods',size: 18,weight: FontWeight.w600,),
            Gap(15),

                      ///cash
            ListTile(
              onTap: ()=>setState(() {selecttedMathod ="Cash";}),
      
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 14),
              tileColor: const Color.fromARGB(249, 121, 85, 72) ,
              leading: Image.asset("images/iconCash-removebg-preview.png",width: 50,),
              title: CustomText(text: " Cash on Delivery ",color: Colors.white,),
              trailing: Radio<String>(
                activeColor: Colors.white,
                value: "Cash", groupValue:selecttedMathod, onChanged: (v){
                 setState(() {
                  selecttedMathod = v!;
      
    });


              }),
            ),
   Gap(10),
    ListTile(
       onTap: ()=>setState(() {selecttedMathod ="Visa";}),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10)
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 5,horizontal: 14),
              tileColor: Colors.blue,
              leading: Image.asset("images/visa.png",width: 80,),
              title: CustomText(text: " Debit card ",color: Colors.white,),
              subtitle: CustomText(text: " **** ***** 9585 ",color: Colors.white,),
              trailing: Radio<String>(
                activeColor: Colors.white,
                value: "Visa", groupValue: selecttedMathod, onChanged: (v){
                   setState(() {
                  selecttedMathod = v!;
      
    });


              }),
            ),
            Gap(5),
            Row(
              children: [
                Checkbox(
                  activeColor: const Color.fromARGB(255, 182, 22, 11),
                  value: true, onChanged:(v){}),
                 CustomText(text: "Save card details for future paymets")
              ],
            ),
         






        ],),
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
                  CustomText(text: "\$ 19.9", size: 22),
                ],
              ),
               CustomButtom(text: "Pay Now", onTap: () {
                          
            showDialog(
  context: context,
  builder: (context) {
      
         return  Dialog(
          backgroundColor: Colors.transparent,
           child: Padding(
             padding: const EdgeInsets.symmetric(vertical: 20),
             child: Container(
                     
                     
                     width: 300,
                   height: 330,
             
                
              decoration: BoxDecoration(
                 color:Colors.white ,
                 
                 borderRadius: BorderRadius.circular(20),
               ),
                
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
               Padding(
                 padding: const EdgeInsets.all(10),
                 child: Image.asset("images/Success.png",width: 150,height: 120,),
               ),
                    
                    Gap(5),
                    CustomText(text: "Success !",size: 20,weight: FontWeight.bold,),
                    Gap(7),
                     CustomText(text: "Your payment was successful. \n A recepi for this purchase \n has been sent to\n your email. ",size: 12,weight: FontWeight.w300,),
                       Gap(7),
                 CustomButtom(text: "Close",white: 220,height: 50,onTap: (){
                    Navigator.of(context).pop();

                 },)

                ],),
              
                    
             
             
             ),
           ),
         );
          

            


               });


               }),
            ],
          ),
        ),
      ),
              
 
    );
  }
}


Widget checkoutWidet(title,price ,isBold,isSamll){
  return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
     CustomText(text: title,  size: isSamll ? 12:15,weight:isBold ?FontWeight.bold :FontWeight.w400  ),

     CustomText(
      color: isBold?Colors.black :Colors.grey.shade600  ,
      text: '$price \$',
     size: isSamll ? 12:15,
     weight:isBold ?FontWeight.bold :FontWeight.w400
     
     ),

           ],);

}