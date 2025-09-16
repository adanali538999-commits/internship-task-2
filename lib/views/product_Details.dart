import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/cart_Details_Screen.dart';

class ProductDetails extends StatefulWidget {
  ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int quantity = 3;

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: EdgeInsets.only(top: height * 0.024, left: width * 0.024),
          child: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.black),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.020),
            Container(
              height: height * 0.260,
              width: width,
              color: Color(0xffEEF0F6),
              child: Center(
                child: Image.asset(
                  "assets/images/category-image-1.png",
                  height: height * 0.300,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: height * 0.024),
            Padding(
              padding: EdgeInsets.only(left: width * 0.040),
              child: Text(
                "Wheat Grain Bag",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: width * 0.040),
              child: Text(
                "Wheat",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xffADADAF),
                  letterSpacing: -1,
                ),
              ),
            ),
            SizedBox(height: height * 0.008),
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: width * 0.040),
                  child: Text(
                    "1200 Rs",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                      color: Color(0xffFF5934),
                      letterSpacing: -1,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: width * 0.015),
                  child: Text(
                    "1600 Rs",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      color: Colors.black.withOpacity(0.4),
                      decoration: TextDecoration.lineThrough,
                      letterSpacing: -1,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.024),
            Padding(
              padding: EdgeInsets.only(left: width * 0.040),
              child: Text(
                "Description",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                ),
              ),
            ),
            SizedBox(height: height * 0.014),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.040),
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.inter(),
                  children: [
                    TextSpan(
                      text:
                      "Sed pellentesque ac nisl ipsum ipsum. Nunc ac malesuada massa faucibus quis. In etiam velit amet mi lorem proin duis ullamcorper et. Enim neque at... ",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 14,
                        color: Color(0xffADADAF),
                      ),
                    ),
                    TextSpan(
                      text: "Read More",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: Color(0xff121212),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(left: width*0.040, right: height*0.040,
            top: height*0.016,bottom: height*0.026),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 5,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(

          children: [
            Row(
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      if (quantity > 1) quantity--;
                    });
                  },
                  child: Container(
                    height: height*0.032,
                    width: 32,
                    decoration: BoxDecoration(
                      color: Color(0xffEEF0F6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.remove, size: 18, color: Color(0xff121212)),
                  ),
                ),
                SizedBox(width: width*0.018),
                Text(
                  quantity.toString().padLeft(2, '0'),
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000),
                  ),
                ),
                SizedBox(width: width*0.018),
                InkWell(
                  onTap: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  child: Container(
                    height: height*0.032,
                    width: 32,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.add, size: 18, color: Colors.white),
                  ),
                ),
              ],
            ),
            Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>CartDetailScreen()));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Added $quantity items to cart"),
                  ),
                );
              },
              child: Text(
                "Add to Cart",
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
