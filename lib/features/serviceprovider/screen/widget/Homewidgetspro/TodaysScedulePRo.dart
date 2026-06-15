import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class Todaysscedulepro extends StatelessWidget {
  final String name ;
  final String address;
  final String photoUrl;
  final String service;
  final String rupees;

  const Todaysscedulepro({super.key, required this.address,required this.name,required this.photoUrl ,required this.rupees,required this.service});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width*0.9,
      child: Card(
        elevation: width*0.02,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(width*0.02)
        ),
        shadowColor: AppPallete.black.withOpacity(0.3),
        child: Padding(
          padding:  EdgeInsets.all(width*0.03),
          child: Column(
            children: [
              Row(
                children: [
                  Text("Service : " ,style: TextStyle(color: AppPallete.black  , fontSize: width*0.04 , fontWeight: FontWeight.bold),),

              SizedBox(height: width*0.02,) ,
              Text(service , style: TextStyle(color: AppPallete.skyBlue, fontWeight: FontWeight.bold , fontSize: width*0.04),),
                  Spacer(),
                  Text("View Full",style: TextStyle(color: AppPallete.skyBlue , fontWeight: FontWeight.bold , fontSize: width*0.03),),
                  IconButton(onPressed: (){},
                      icon: Icon(CupertinoIcons.forward , size: width*0.04, color: Colors.blue ))
                ],
              ) ,
              SizedBox(height: width*0.02,) ,
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage:NetworkImage(photoUrl),
                    radius: width*0.06,
                  ) ,
                  SizedBox(width: width*0.02,) ,
                  Text(name, style: TextStyle(color: AppPallete.black , fontSize: width*0.05 , fontWeight: FontWeight.bold),) ,


                ],
              ) ,
              SizedBox(height: width*0.03,) ,
              Row(
                children: [
                  Text(address,overflow: TextOverflow.ellipsis, softWrap: true,maxLines : 3 ,style: TextStyle(color: AppPallete.black ,fontSize: width*0.04 , fontWeight: FontWeight.w600),) ,
                  Spacer(),
                  Text("₹ ${rupees} " ,style: TextStyle(color: AppPallete.royalBlue , fontWeight: FontWeight.bold , fontSize: width*0.05),),
                ],
              )

            ],
          ),
        ),
      ),

    );
  }
}
