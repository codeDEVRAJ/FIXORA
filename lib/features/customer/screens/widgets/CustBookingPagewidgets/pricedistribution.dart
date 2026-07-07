import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Pricedistribution extends StatelessWidget {
  final String name;
  final String price;
  const Pricedistribution({super.key , required this.name , required this.price});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.02),
      child: Row(
        children: [
          Text(name , style: TextStyle(color: AppPallete.gray , fontWeight: FontWeight.w600 ,fontSize: width*0.04 ),) ,
          Spacer() ,
          Text("₹ ${price}" ,style: TextStyle(color:AppPallete.black.withOpacity(0.9) ,fontSize: width*0.04 , fontWeight: FontWeight.w700),)
        ],
      ),
    );
  }
}
