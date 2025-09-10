import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/product_card.dart';

class SavedFavoriteScreen extends StatelessWidget {
   SavedFavoriteScreen({super.key});

   final List<Map<String, dynamic>> products = [
     {"name": "Neon Wheat", "price": "1200 Rs", "oldPrice": "1600 Rs", "image": "assets/images/category-image-1.png"},
     {"name": "Brand Wheat", "price": "1500 Rs", "oldPrice": "1800 Rs", "image": "assets/images/category-image-1.png"},
     {"name": "Premium Wheat", "price": "2000 Rs", "oldPrice": "2500 Rs", "image": "assets/images/category-image-1.png"},
     {"name": "Fresh Wheat", "price": "1000 Rs", "oldPrice": "1400 Rs", "image": "assets/images/category-image-1.png"},
   ];

   TextEditingController searchcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
        backgroundColor: Colors.white,
        title:  Padding(
          padding:  EdgeInsets.only(top: height*0.020),
          child: Center(
            child: Text(
              "Saved Items",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: Color(0xff121212),
                  letterSpacing: -1
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
    ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height*0.020,),

          Padding(
            padding:  EdgeInsets.symmetric(horizontal: width*0.060),
            child: Container(

              decoration: BoxDecoration(
                color: Color(0xffEEF0F6),
                borderRadius: BorderRadius.circular(10),
                // border: Border.all(   color: Color(0xffEEF0F6),
                //width: 1
              ),

              child: Padding(
                padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
                child: TextField(
                  controller: searchcontroller,
                  keyboardType: TextInputType.name,

                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search,
                      color: Color(0xffADADAF),size: 24,),
                    border: InputBorder.none,
                    label:  Text(
                      "Search",
                      style: GoogleFonts.inter(
                        color: Color(0xffADADAF),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: height*0.020,),
          Divider(height: 1,color: Color(0xffEEF0F6),
          ),
          SizedBox(height: height*0.006,),
          Divider(height: 1,color: Color(0xffEEF0F6),
          ),
          SizedBox(height: height*0.020,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.060),
            child: GridView.builder(
              itemCount: products.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: width * 0.028,
                mainAxisSpacing: height * 0.018,

                childAspectRatio: (width * 0.42) / (height * 0.360),
              ),
              itemBuilder: (context, index) {
                final p = products[index];
                return ProductCard(
                  height: height,
                  width: width,
                  name: p["name"]!,
                  imagePath: p["image"]!,
                  price: p["price"]!,
                  oldPrice: p["oldPrice"]!,
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}
