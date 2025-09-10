import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/orders_Details.dart';


class OrderCompleted extends StatelessWidget {
  OrderCompleted({super.key});

  final List<OrderModel> orders = [
    OrderModel(
      id: "KR21241",
      items: 3,
      address: "SD-21, North Nazimabad, Karachi",
      status: "Completed",
      amount: "7400 Rs",
      expectedDelivery: "Monday, 14 April",
    ),
    OrderModel(
      id: "KR21242",
      items: 5,
      address: "Gulshan Block 5, Karachi",
      status: "Completed",
      amount: "12500 Rs",
      expectedDelivery: "Tuesday, 15 April",
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: EdgeInsets.all(width * 0.04),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Container(
            margin: EdgeInsets.only(bottom: height * 0.015),
            padding: EdgeInsets.all(width * 0.04),
            decoration: BoxDecoration(
              color: const Color(0xffEEF0F6),
              borderRadius: BorderRadius.circular(width * 0.03),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Top Row: ID + Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "ID # ${order.id}",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff121212),
                        letterSpacing: -1
                      ),
                    ),

                  ],
                ),

                SizedBox(height: height * 0.002),

                /// Items
                Text(
                  "${order.items} Items",
                  style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,

                      letterSpacing: -1,
                    color: Colors.black.withOpacity(0.4),
                  ),
                ),

                SizedBox(height: height * 0.002),
                
                Row(
                  children: [
                    Text(
                      order.address,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,

                        letterSpacing: -1,
                        color: Colors.black.withOpacity(0.4),
                      ),
                    ),
                    Spacer(),
                    SizedBox(height: height*0.002,),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.03,
                        vertical: height * 0.003,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xff17B556).withOpacity(0.13),
                        borderRadius: BorderRadius.circular(width * 0.04),
                      ),
                      child: Text(
                        order.status,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff17B556),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.023),
                Row(

                  children: [

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Amount",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1,
                            color: Colors.black.withOpacity(0.4),
                          ),
                        ),
                        Text(
                          order.amount,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color:  Color(0xffFF5934),
                            letterSpacing: -1,
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal:width*0.019,),
                      child: SizedBox(
                        height: height * 0.05, // set custom height
                        child: VerticalDivider(
                          color: Colors.black.withOpacity(0.25),
                          thickness: 1,

                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Expected Delivery",
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black.withOpacity(0.4),
                            letterSpacing: -1
                          ),
                        ),
                        Text(
                          order.expectedDelivery,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff121212),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
