import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/notifications_Screen.dart';
import 'package:internship_task_2/views/product_card.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> products = [
    {"name": "Neon Wheat", "price": "1200 Rs", "oldPrice": "1600 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Brand Wheat", "price": "1500 Rs", "oldPrice": "1800 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Premium Wheat", "price": "2000 Rs", "oldPrice": "2500 Rs", "image": "assets/images/category-image-1.png"},
    {"name": "Fresh Wheat", "price": "1000 Rs", "oldPrice": "1400 Rs", "image": "assets/images/category-image-1.png"},
  ];

  final List<Map<String, String>> grains = [
    {"name": "Rice", "image": "assets/images/rice.png"},
    {"name": "Wheat", "image": "assets/images/wheat.png"},
    {"name": "Oats", "image": "assets/images/oats.png"},
    {"name": "Barley", "image": "assets/images/baney.png"},
    {"name": "Corn", "image": "assets/images/com.png"},
    {"name": "Wheat", "image": "assets/images/wheat.png"},
    {"name": "Oats", "image": "assets/images/oats.png"},
    {"name": "Barley", "image": "assets/images/baney.png"},
    {"name": "Corn", "image": "assets/images/com.png"},
  ];

  TextEditingController searchcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding:EdgeInsets.only(left:width*0.021),
          child: Image.asset("assets/images/menu-icon.png",width: 24,),
        ),
        title: Center(
          child: Text("Dokan",
            style:GoogleFonts.kronaOne(
                fontWeight: FontWeight.w400,
                fontSize: 21.18,
                color: Color(0xffFF5934),
                letterSpacing: -1
            ) ,),
        ),
        actions: [
          Padding(
            padding:EdgeInsets.only(right:width*0.021),
            child: GestureDetector(onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>NotificationsScreen()));
            },child: Image.asset("assets/images/notification-homepage.png"))
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height*0.020,),
            Container(
                height: height*0.260,
                width: width,
                child: Image.asset("assets/images/homepage-1.png",
                  fit: BoxFit.cover,),
            ),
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
            Padding(
        padding:  EdgeInsets.only(left: width*0.040,right: width*0.040),
        child: Container(
          child: GridView.builder(
          shrinkWrap: true, // important for inside Column/SingleChildScrollView
          physics: NeverScrollableScrollPhysics(), // prevent inner scrolling
          itemCount: grains.length + 1, // +1 for "Show All"
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5, // 5 per row
          childAspectRatio: 0.8, // adjust height/width ratio
          ),
          itemBuilder: (context, index) {
            if (index == grains.length) {
              // Show All button
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/show-all.png"),
                  SizedBox(height: height*0.005),
                  Text(
                    "Show All",
                    style: GoogleFonts.inter(
            color: Color(0xffFF5934),
            fontWeight: FontWeight.w500,
            fontSize: 14,
            letterSpacing: -1,
            ),
                  ),
                ],
              );
            }

            final item = grains[index];
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(item["image"]!),
                  backgroundColor: Colors.grey[200],
                ),
                SizedBox(height: height*0.005),
                Text(item["name"]!,
                  style: GoogleFonts.inter(
                    color: Color(0xff000000),
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    letterSpacing: -1,
                  ),
                ),
              ],
            );
          }),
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
              padding:  EdgeInsets.symmetric(horizontal: width*0.060),
              child: Text(
                "Recommended for you",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                    color: Color(0xff121212),
                    letterSpacing: -1
                ),
              ),
            ),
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
      ),

    );


  }
}
