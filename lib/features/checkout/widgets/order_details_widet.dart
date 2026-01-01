//import 'package:electronics_store/features/checkout/views/checkout_view.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class OrderDetailsWidet extends StatelessWidget {
  const OrderDetailsWidet({super.key, required this.order, required this.taxes, required this.fees, required this.total});
  final String order,taxes,fees,total;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      checkoutWidet('Order ', order,false ,false),
           Gap(10),
           checkoutWidet('Tasxes ', taxes,false ,false),
           Gap(10),
           checkoutWidet('Delivery fees ', fees,false ,false),
           Gap(10),
           Divider(),
           Gap(10),

            checkoutWidet('Total ', total,true,false),
            Gap(10),

             checkoutWidet('Estimated delivery time :', "15 - 30 mins ",true,true),
    ],);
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