import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/orders_Details.dart';

class OrderDetails extends StatelessWidget {
  OrderDetails({super.key});


  final OrderModel order = OrderModel(
    id: "#KR21241",
    items: 3,
    address: "SD-21, North Nazimabad, Karachi",
    status: "Confirmed",
    amount: "7400 Rs",
    expectedDelivery: "Monday, 14 April",
  );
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
  SizedBox(height: height*0.020,),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: width*0.040),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Order Details",
              style: GoogleFonts.inter(
                color: Color(0xff121212),
                fontWeight: FontWeight.w700,
                fontSize: 24,
                letterSpacing: -1,
              ),
            ),
            Image.asset("assets/images/whatsapp-icon.png",width: 24,),
          ],
        ),
      ),
    SizedBox(height: height * 0.024),
    Padding(
      padding: EdgeInsets.only(left: width*0.040,right: width*0.040),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(width * 0.04),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order Details",
                style: GoogleFonts.inter(
                  color: Color(0xff121212),
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: -1,
                )),

            SizedBox(height: height * 0.020),
            Divider(height: 1, color: Color(0xffEEF0F6)),
            SizedBox(height: height * 0.006),
            Divider(height: 1, color: Color(0xffEEF0F6)),
            SizedBox(height: height * 0.024),

            // Order ID
            Text("Order ID",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.4),
                  letterSpacing: -1,
                )),
            Text(order.id,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                )),
            SizedBox(height: height * 0.016),

            // Number of Items
            Text("Number of Items",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.4),
                  letterSpacing: -1,
                )),
            Text("${order.items}",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                )),
            SizedBox(height: height * 0.016),

            // Delivery Address
            Text("Delivery Address",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.4),
                  letterSpacing: -1,
                )),
            SizedBox(height: height * 0.004),
            Text(order.address,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                )),
            SizedBox(height: height * 0.016),

            // Expected Delivery
            Text("Expected Delivery",
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black.withOpacity(0.4),
                  letterSpacing: -1,
                )),
            SizedBox(height: height * 0.004),
            Text(order.expectedDelivery,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xff121212),
                )),

            SizedBox(height: height * 0.010),
            Divider(color: Color(0xffEEF0F6)),
            SizedBox(height: height * 0.006),
            Divider(color: Color(0xffEEF0F6)),
            SizedBox(height: height * 0.010),

            // Total
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xff121212),
                      letterSpacing: -1,
                    )),
                Text(order.amount,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffFF5934),
                      letterSpacing: -1,
                    )),
              ],
            ),
          ],
        ),
      ),
    ),
  ],
),
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: height * 0.065,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: Text("Download Invoice",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: -1
                      )),
                ),
              ),
            ),
            SizedBox(width: width * 0.04),
            Expanded(
              child: SizedBox(
                height: height * 0.065,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF5934),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {},
                  child: Text("Cancel Order",
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                        letterSpacing: -1
                      )),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
