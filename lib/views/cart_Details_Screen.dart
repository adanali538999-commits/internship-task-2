import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/checkout_Screen.dart';

import '../models/cart.dart';

class CartDetailScreen extends StatefulWidget {
  @override
  _CartDetailScreenState createState() => _CartDetailScreenState();
}

class _CartDetailScreenState extends State<CartDetailScreen> {
  List<CartItem> cartItems = [
    CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
    CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
   CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
    CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
    CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
   CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
    ),
    CartItem(
      name: "Wheat Grain Bag",
      image: "assets/images/category-image-1.png",
      weight: 10,
      price: 1200,
      oldPrice: 1600,
      quantity: 3,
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
        title:  Padding(
          padding:  EdgeInsets.only(top: height*0.020),
          child: Center(
            child: Text(
              "Cart",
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
          Divider(height: 1,color: Color(0xffEEF0F6),
          ),
          SizedBox(height: height*0.006,),
          Divider(height: 1,color: Color(0xffEEF0F6),
          ),
          SizedBox(height: height*0.020,),
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Dismissible(
                  key: Key(item.name + index.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Color(0xffFF5934),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(Icons.delete, color: Colors.white),
                        SizedBox(width: 5),
                        Text(
                          "Delete",
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onDismissed: (direction) {
                    setState(() {
                      cartItems.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${item.name} removed from cart")),
                    );
                  },
                  child: Container(
                    margin: EdgeInsets.all(width * 0.02),
                    padding: EdgeInsets.all(width * 0.03),
                    decoration: BoxDecoration(
                      color: Color(0xffEEF0F6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(width * 0.05),
                          child: Image.asset(
                            item.image,
                            height: height * 0.05,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: width * 0.025),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.name,
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff121212),
                                  )),
                              Text("x ${item.weight} Kg",
                                  style: GoogleFonts.inter(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff000000).withOpacity(0.4),
                                  )),
                              Row(
                                children: [
                                  Text(
                                    "${item.price.toStringAsFixed(0)} Rs",
                                    style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xffFF5934),
                                    ),
                                  ),
                                  SizedBox(width: width * 0.02),
                                  Text(
                                    "${item.oldPrice.toStringAsFixed(0)} Rs",
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.lineThrough,
                                      color: Color(0xff000000).withOpacity(0.4),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                setState(() {
                                  if (item.quantity > 1) item.quantity--;
                                });
                              },
                              child: Container(
                                height: height * 0.04,
                                width: width * 0.08,
                                decoration: BoxDecoration(
                                  color: Color(0xffEEF0F6),
                                  borderRadius: BorderRadius.circular(width * 0.025),
                                ),
                                child:
                                Icon(Icons.remove, size: 18, color: Color(0xff121212)),
                              ),
                            ),
                            SizedBox(width: width * 0.018),
                            Text(
                              item.quantity.toString().padLeft(2, '0'),
                              style: GoogleFonts.inter(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff000000),
                              ),
                            ),
                            SizedBox(width: width * 0.018),
                            InkWell(
                              onTap: () {
                                setState(() {
                                  item.quantity++;
                                });
                              },
                              child: Container(
                                height: height * 0.04,
                                width: width * 0.08,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.circular(width * 0.025),
                                ),
                                child: Icon(Icons.add, size: 18, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
SizedBox(height: height*0.126,),
          Divider(height: 1,color: Color(0xff000000).withOpacity(0.2),
          ),
          SizedBox(height: height*0.014,),
          Padding(
            padding:  EdgeInsets.only(left: width*0.040,right: width*0.040),
            child: Container(
              height: height*0.1,
              width: double.infinity,
              child: Row(
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total",
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,

                          color: Color(0xff000000).withOpacity(0.4),
                        ),
                      ),
                      Text(
                        "7200 Rs",
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xffFF5934),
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
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CheckoutScreen()));
                    },
                    child: Text(
                      "Buy Now",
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
          ),
          SizedBox(height: height*0.014,),
          Divider(height: 1,color: Color(0xff000000).withOpacity(0.2),
          ),
          SizedBox(height: height*0.014,),
        ],
      ),
    );
  }
}
