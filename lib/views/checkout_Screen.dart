import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/models/delivery_address.dart';
import 'package:internship_task_2/views/order_Placed_Screen.dart';
import '../models/cart.dart';

class CheckoutScreen extends StatefulWidget {
  CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final List<DeliveryAddress> deliverylist = [
    DeliveryAddress(
      name: "Muhammad Wajahat",
      address: "SD-21, North Nazimabad, Karachi",
      phone: "+92321-6646491",
    ),
  ];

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
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.only(top: height * 0.024, left: width * 0.024),
          child: IconButton(onPressed: () {
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back)),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.020),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.040),
            child: Row(
              children: [
                Text(
                  "Checkout",
                  style: GoogleFonts.inter(
                    color: Color(0xff121212),
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    letterSpacing: -1,
                  ),
                ),
                Spacer(),
                Icon(Icons.more_vert, size: 24),
              ],
            ),
          ),
          SizedBox(height: height * 0.020),
          Divider(height: 1, color: Color(0xffEEF0F6)),
          SizedBox(height: height * 0.006),
          Divider(height: 1, color: Color(0xffEEF0F6)),
          SizedBox(height: height * 0.024),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.040),
            child: Text(
              "Delivery Address",
              style: GoogleFonts.inter(
                color: Color(0xff121212),
                fontWeight: FontWeight.w600,
                fontSize: 18,
                letterSpacing: -1,
              ),
            ),
          ),
          SizedBox(height: height * 0.010),
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(width * 0.02),
            padding: EdgeInsets.all(width * 0.03),
            decoration: BoxDecoration(
              color: Color(0xffEEF0F6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deliverylist[0].address,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff121212),
                  ),
                ),
                SizedBox(height: height * 0.005),
                Text(
                  deliverylist[0].name,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000).withOpacity(0.4),
                  ),
                ),
                SizedBox(height: height * 0.005),
                Text(
                  deliverylist[0].phone,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xff000000).withOpacity(0.4),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.016),
          Padding(
            padding: EdgeInsets.only(left: width * 0.040),
            child: Text(
              "Items",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xff121212),
              ),
            ),
          ),
          SizedBox(height: height * 0.010),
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
                        SizedBox(
                          width: width * 0.18,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "Quantity",
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff000000).withOpacity(0.4),
                                ),
                              ),
                              Text(
                                item.quantity.toString().padLeft(2, '0'),
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff000000),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: height*0.016,),
          Padding(
            padding: EdgeInsets.only(left: width * 0.040),
            child: Text(
              "Sales Person",
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xff121212),
              ),
            ),
          ),
          SizedBox(height: height*0.032,),

        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min, // makes column fit its content
        children: [
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.black.withOpacity(0.2),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: width * 0.040,
              right: width * 0.040,
              bottom: height * 0.020,
            ),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(height: height*0.010,),
                    Text(
                      "Total",
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff000000).withOpacity(0.4),
                      ),
                    ),
                    Text(
                      "7200 Rs", // later replace with calculated total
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
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>ReceiptScreen()));
                  },
                  child: Text(
                    "Place Order",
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
        ],
      ),

    );
  }
}
