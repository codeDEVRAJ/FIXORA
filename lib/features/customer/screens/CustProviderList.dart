import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/CustprovListCard.dart';
import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/filterscontainer.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fixora/features/customer/screens/widgets/CustPrciderListWidget/SearchField.dart';
class Custproviderlist extends StatelessWidget {
  final TextEditingController SearchControllerProviderList  = TextEditingController();
   Custproviderlist({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Padding(
              padding:  EdgeInsets.only(left: width*0.03),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("All Service Providers" , style: GoogleFonts.sora(fontWeight: FontWeight.bold , fontSize: width*0.04 , color: AppPallete.black),) ,
                  Text("Full Directory",style: TextStyle(color: AppPallete.textHint , fontSize: width*0.02, fontWeight: FontWeight.w500),)
                ],
              ),
            ),
            Spacer(),
            Icon(Icons.sort_outlined , size: width*0.04 ,color: AppPallete.black,) ,
            SizedBox(width: width*0.02,) ,
            Container(
              decoration: BoxDecoration(
                color: AppPallete.white,
                borderRadius: BorderRadius.circular(width*0.01),
              ),
              child: Icon(Icons.home_repair_service_outlined, size: width*0.03,color: AppPallete.black,),
            )
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(width*0.03),
          child: Column(
            children: [
              Searchfield(SearchControllerProviderList: SearchControllerProviderList,
                  hintText: "Search By Name or Location") ,
              SizedBox(height: width*0.04,) ,
              Row(
                children: [
                  Text("Browse by category" ,style: GoogleFonts.sora(fontSize: width*0.04 , fontWeight: FontWeight.bold , color: AppPallete.black),) ,
                  Spacer(),
                  Text("View All Filters" ,style: TextStyle(color: AppPallete.skyBlue , fontWeight: FontWeight.bold , fontSize: width*0.03),),
                ],
              ),
              SizedBox(height: width*0.02,) ,
              SizedBox(
                height: width*0.2,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Filterscontainer(name: "Top Rated", onPressed: (){}),
                      Filterscontainer(name: "Mumbai", onPressed: (){}),
                      Filterscontainer(name: "400-1000", onPressed: (){}),
                      Filterscontainer(name: "Rating 4.5+", onPressed: (){}),
                    ],
                  ),
                ),
              ),
              SizedBox(height: width*0.02,) ,
             Column(
               children: [
Custprovlistcard(name: "Devraj",
    location: "Mumbai",
    photolink: "",
    description: "abc desrdfjkkasjkdsj",
    work:"Carpenter",
    ratings: "3.5",
    totalReviews: "129 reviews"),
                 Custprovlistcard(name: "Kalyan",
                     location: "Mumbai",
                     photolink: "",
                     description: "abc desrdfjkkasjkdsj",
                     work:"Mechanic",
                     ratings: "3.5",
                     totalReviews: "129 reviews") ,
                 Custprovlistcard(name: "Prathamesh",
                     location: "Pune",
                     photolink: "",
                     description: "abc desrdfjkkasjkdsj",
                     work:"painter",
                     ratings: "3.5",
                     totalReviews: "129 reviews")
               ],
             )
            ],
          ),
        ),
      ),
    );
  }
}
