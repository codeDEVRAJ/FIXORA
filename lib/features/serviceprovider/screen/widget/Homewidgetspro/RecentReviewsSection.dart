import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';class Recentreviewssection extends StatelessWidget {
  final String imageLink;
  final String name;
  final String review;
  final String rating;

  const Recentreviewssection({
    super.key,
    required this.rating,
    required this.imageLink,
    required this.name,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return SizedBox(
      width: width,

      child: Card(
        elevation: width * 0.02,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(width * 0.03),
        ),

        child: Padding(
          padding: EdgeInsets.all(width * 0.03),

          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              CircleAvatar(
                backgroundImage: NetworkImage(imageLink),
                radius: width * 0.06,
              ),

              SizedBox(width: width * 0.03),

              Expanded( // IMPORTANT
                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Row(
                      children: [

                        Expanded(
                          child: Text(
                            name,

                            overflow:
                            TextOverflow.ellipsis,

                            style: TextStyle(
                              color: AppPallete.black,
                              fontWeight:
                              FontWeight.bold,
                              fontSize:
                              width * 0.04,
                            ),
                          ),
                        ),

                        Icon(
                          Icons.star_border,
                          size: width * 0.04,
                          color: AppPallete.lightBlue,
                        ),

                        SizedBox(width: width * 0.01),

                        Text(
                          rating,

                          style: TextStyle(
                            color:
                            AppPallete.textHint,
                            fontSize:
                            width * 0.03,
                          ),
                        ),

                      ],
                    ),

                    SizedBox(
                        height: width * 0.02),

                    Text(
                      review,

                      maxLines: 3,

                      overflow:
                      TextOverflow.ellipsis,

                      style: TextStyle(
                        color:
                        AppPallete.textHint,

                        fontSize:
                        width * 0.03,
                      ),
                    ),

                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}