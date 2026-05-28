import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
import 'package:fixora/features/customer/auth/screen/widget/buttonCust.dart';
class Togglebutton extends StatelessWidget {
  const Togglebutton({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      height: width*0.2,
      decoration: BoxDecoration(
        color: AppPallete.gray.withOpacity(0.1),
        borderRadius: BorderRadius.circular(width*0.04)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Padding(
              padding:  EdgeInsets.all(width * 0.02),
              child: ButtonCust(onPressed: (){},
                  name: "Customer",
                  iconData: Icons.person,
                  iconColor: AppPallete.white,
                  buttonColor: AppPallete.white,
                  backgroundColor: AppPallete.primary),
            ),
          ) ,
          Expanded(
            child: Padding(
              padding:  EdgeInsets.all(width * 0.02),
              child: ButtonCust(onPressed: (){},
                  name: "Service Provider",
                  iconData: Icons.security,
                  iconColor: AppPallete.white,
                  buttonColor: AppPallete.white,
                  backgroundColor: AppPallete.primary),
            ),
          )
        ],
      ),
    );
  }
}

