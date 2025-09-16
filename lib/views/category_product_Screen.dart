import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/models/category-brand.dart';
import 'package:internship_task_2/views/product_card.dart';

class CategoryProductScreen extends StatefulWidget {
   CategoryProductScreen({super.key});

  @override
  State<CategoryProductScreen> createState() => _CategoryProductScreenState();
}

class _CategoryProductScreenState extends State<CategoryProductScreen> {



  final List<Map<String, dynamic>> products = [
    {"name": "Neon Wheat", "price": "1200 Rs", "oldPrice": "1600 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Brand Wheat", "price": "1500 Rs", "oldPrice": "1800 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Premium Wheat", "price": "2000 Rs", "oldPrice": "2500 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Fresh Wheat", "price": "1000 Rs", "oldPrice": "1400 Rs", "image": "assets/images/category-image-1.png"},
  ];

  int selectedIndex = -1;
   final List<CategoryBrand> categorybrandlist = [
   CategoryBrand(
   brandimage: "assets/images/image 1.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-2.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-3.png",
   brandname: "Neon",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-4.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-55.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-6.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-55.png",
   brandname: "Brand",
   ),
     CategoryBrand(
   brandimage: "assets/images/image-6.png",
   brandname: "Brand",
   ),
   ];

  @override
  Widget build(BuildContext context) {

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Padding(
          padding:EdgeInsets.only(top: height*0.024,left: width*0.024),
          child: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back),),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          SizedBox(height: height*0.020,),
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: width*0.060,right: width*0.015),
                  child: Image.asset("assets/images/wheat.png",width: 33,),
                ),
                Text(
                  "Wheat",
                  style: GoogleFonts.inter(
                    color: Color(0xff121212),
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    letterSpacing: -1,
                  ),
                ),
              ],
            ),
            SizedBox(height: height*0.024,),
            Divider(height: 1,color: Color(0xffEEF0F6),

            ),
            SizedBox(height: height*0.006,),
            Divider(height: 1,color: Color(0xffEEF0F6),

            ),
            SizedBox(height: height*0.024,),
            Padding(
              padding: EdgeInsets.only(left: width*0.060,right: width*0.060),
              child: Text(
                "Choose Brands",
                style: GoogleFonts.inter(
                  color: Color(0xff121212),
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: -1,
                ),
              ),
            ),
            SizedBox(height: height*0.016,),
            SizedBox(
              height: height*0.150,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categorybrandlist.length,
                padding: EdgeInsets.only(left: width*0.040),
                itemBuilder: (context, index) {

                  final isSelected = selectedIndex == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(right: width*0.016),
                      child: Column(
                        children: [
                          CircleAvatar(
                            radius:height*0.05,
                            backgroundColor: isSelected ? Color(0xffFF5934).withOpacity(0.24) : Colors.grey[200],
                            child: Center(
                              child: Image.asset(
                                categorybrandlist[index].brandimage.toString(),width: 45,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                           SizedBox(height: height*0.006),
                      Text(
                        categorybrandlist[index].brandname.toString(),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: isSelected ? Color(0xffFF5934) : Color(0xff000000),
                            letterSpacing: -1
                        ),
                      ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: height*0.024,),
            Padding(
              padding: EdgeInsets.only(left: width*0.060,right: width*0.015),
              child: Text(
                "Neon’s Wheat",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color:  Color(0xff121212),
                    letterSpacing: -1
                ),
              ),
            ),
            SizedBox(height: height*0.014,),
           //ok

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


//ok
        ],
        ),
      ),
    );
  }
}
