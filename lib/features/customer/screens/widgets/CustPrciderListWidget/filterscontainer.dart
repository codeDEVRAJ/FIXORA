import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Filterscontainer extends StatelessWidget {
  final String name;
  final VoidCallback onPressed;
  const Filterscontainer({super.key , required this.name , required this.onPressed});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return
       GestureDetector(
         onTap: onPressed,
         child: Padding(
           padding:  EdgeInsets.all(width*0.03),
           child: Container(
             padding: EdgeInsets.all(width*0.02),
            height: width*0.2,
            decoration: BoxDecoration(
              color: AppPallete.white,
              borderRadius: BorderRadius.circular(width*0.04)
            ),
            child: Center(child: Text(name , style: TextStyle(color: AppPallete.black, fontSize: width*0.04, fontWeight: FontWeight.w500 ),)),
                 ),
         ),
       );
    }
}
