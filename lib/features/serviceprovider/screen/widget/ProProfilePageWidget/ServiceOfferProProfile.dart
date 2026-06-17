import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Serviceofferproprofile extends StatelessWidget {
  final String name;
  final String rs;
  const Serviceofferproprofile({super.key, required this.name,required this.rs});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding:  EdgeInsets.all(width*0.03),
      child: IntrinsicWidth(
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadiusGeometry.circular(width*0.1),
            border: Border.all(
              color: AppPallete.black.withOpacity(0.3)
            ),
            boxShadow: [BoxShadow(
              color: AppPallete.black.withOpacity(0.2)
            )]
          ),
          child: Padding(
            padding:  EdgeInsets.all(width*0.03),
            child: Row(
              children: [
                Text(name, style: TextStyle(color: AppPallete.black , fontSize: width*0.04 , fontWeight:FontWeight.w600 ),) ,
                SizedBox(width: width*0.04,) ,
                Container(
                  height: width*0.04,
                  width: width*0.005,
                  decoration: BoxDecoration(
                    color: AppPallete.textHint
                  ),
                )  ,
                SizedBox(width: width*0.03,) ,
                Text("₹ ${rs}/hr" , style: TextStyle(color: AppPallete.royalBlue, fontSize: width*0.04 , fontWeight: FontWeight.bold),) ,
        
              ],
            ),
          ),
        ),
      ),
    );
  }
}
