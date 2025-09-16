import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/cart_Details_Screen.dart';
import 'package:internship_task_2/views/product_Details.dart';

class ProductCard extends StatelessWidget {
  ProductCard({
    required this.height,
    required this.width,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.oldPrice,
  });

  final double height;
  final double width;
  final String name;
  final String imagePath;
  final String price;
  final String oldPrice;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xffEEF0F6),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: width * 0.012,
              right: width * 0.012,
              top: height * 0.021,
              bottom: height * 0.003,
            ),
            child: Center(
              child: Image.asset(imagePath),
            ),
          ),
          Center(
            child: Container(
              height: height * 0.110,
              width: width * 0.370,
              decoration: BoxDecoration(
                color: Color(0xffFFFFFF).withOpacity(0.8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: height * 0.006,
                      left: width * 0.016,
                    ),
                    child: Text(
                      name,
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xff121212),
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.005),
                  Divider(height: 1, color: Color(0xffEEF0F6)),
                  SizedBox(height: height * 0.006),
                  Divider(height: 1, color: Color(0xffEEF0F6)),
                  SizedBox(height: height * 0.005),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              top: height * 0.006,
                              left: width * 0.016,
                            ),
                            child: Text(
                              price,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: Color(0xffFF5934),
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                          SizedBox(height: height * 0.001),
                          Padding(
                            padding: EdgeInsets.only(left: width * 0.016),
                            child: Text(
                              oldPrice,
                              style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: Color(0xff000000).withOpacity(0.4),
                                decoration: TextDecoration.lineThrough,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.only(right: width * 0.016),
                        child: Container(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Icon(
                                Icons.favorite,
                                size: 24,
                                color: Color(0xffFF5934).withOpacity(0.24),
                              ),
                              Icon(
                                Icons.favorite_border,
                                size: 24,
                                color: Color(0xffFF5934).withOpacity(0.7),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: height * 0.009),
          Padding(
            padding: EdgeInsets.only(
              left: width * 0.020,
              right: width * 0.020,
            ),
            child: SizedBox(
              height: height * 0.05,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>ProductDetails()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff000000),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Buy Now",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    letterSpacing: -1,
                    color: Color(0xffFFFFFF),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: height * 0.011),
        ],
      ),
    );
  }
}
