import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/models/order_receipt.dart';
import 'package:intl/intl.dart';
import 'package:flutter_custom_clippers/flutter_custom_clippers.dart';

class ReceiptScreen extends StatelessWidget {
  final receipt = ReceiptModel(
    paidBy: "Muhammad Wajahat",
    items: [
      ReceiptItem(name: "10 KG Wheat Bag", quantity: 10),
      ReceiptItem(name: "10 KG Sugar Bag", quantity: 5),
      ReceiptItem(name: "5 KG Rice Bag", quantity: 7),
    ],
    itemsPrice: 32300,
    discount: 300,
    totalBill: 32400,
    dateTime: DateTime.now(),
    reference: "0x12414131255",
  );

  ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor:  Color(0xffFF5934),
      appBar: AppBar(
        backgroundColor:  Color(0xffFF5934),
        elevation: 0,
        leading: IconButton(
          icon:  Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body:  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height*0.023,),
          Center(
            child: ClipPath(

              clipper: CustomZigZagClipper(
                zigzagHeight: 6,
                zigzagWidth: 20,
                cornerRadius: 16,
                cutPositions: [
                  height * 0.30,
                  height * 0.52,
                ],
              ),

                child: Container(
                  width: width * 0.8,
                  height: height*0.7,
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05,
                    vertical: height * 0.03,
                  ),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      /// Logo
                      Text(
                        "Dokan",
                        textHeightBehavior: TextHeightBehavior(
                          applyHeightToFirstAscent: false,
                          applyHeightToLastDescent: false,
                        ),
                        style: GoogleFonts.kronaOne(
                          fontWeight: FontWeight.w400,

                          fontSize: 28.4,
                          letterSpacing: -2.34,
                          height: 1,
                          color: Color(0xffFF5934),
                        ),
                      ),
                      Padding(
                        padding:  EdgeInsets.only(left: width*0.162,),
                        child: Transform.translate(
                          offset:  Offset(0, -8),
                          child: Text(
                            "Retailer App",
                            textHeightBehavior:  TextHeightBehavior(
                              applyHeightToFirstAscent: false,
                              applyHeightToLastDescent: false,
                            ),
                            style: GoogleFonts.kronaOne(
                              fontWeight: FontWeight.w500,
                              fontSize: 11.11,
                              letterSpacing: -1,
                              height: 1,
                              color: Color(0xff121212),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.028),

                      Text(
                        "Transaction Completed",
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: Color(0xff121212),
                          letterSpacing: -1
                        ),
                      ),

                      SizedBox(height: height * 0.001),

                      Text(
                        DateFormat("HH:mm dd-MM-yyyy").format(receipt.dateTime),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                            color: Color(0xff2E2E2E),
                            letterSpacing: -1
                        ),
                      ),

                      SizedBox(height: height * 0.022),

                      /// Total Amount
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.08,
                          vertical: height * 0.015,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffEEF4EB),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          "${receipt.totalBill.toStringAsFixed(0)} Rs",
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w700,
                              fontSize: 32,
                              color: Color(0xffFF5934),
                              letterSpacing: -1
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.021),
                      DottedLine(
                        dashLength: 6,
                        dashGapLength: 4,
                        lineThickness: 1,
                        dashColor: Colors.grey,
                      ),
                      SizedBox(height: height * 0.023),
                      /// Paid by
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Paid by:",
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Color(0xff2E2E2E),
                              letterSpacing: -1),
                          ),
                          Text(receipt.paidBy,
                              style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Color(0xff000000),
                              letterSpacing: -1
                          ),
                          ),
                        ],
                      ),


                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Items:",
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Color(0xff2E2E2E),
                              letterSpacing: -1,
                            ),
                          ),
Spacer(),
                          /// Loop all items with name + quantity
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (var item in receipt.items)
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "${item.name}",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                            color: Color(0xff000000),
                                            letterSpacing: -1,
                                          ),
                                        ),
                                        TextSpan(
                                          text: " x ${item.quantity}",
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                            color: Color(0xffFF5934),
                                            letterSpacing: -1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.02),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Items Price:", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Color(0xff2E2E2E),
                              letterSpacing: -1),),
                          Text("${receipt.itemsPrice} Rs", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Color(0xff000000),
                              letterSpacing: -1
                          ),),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Discount:", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Color(0xff2E2E2E),
                              letterSpacing: -1),),
                          Text("-${receipt.discount} Rs", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Color(0xff000000),
                              letterSpacing: -1
                          ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Total Bill:", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 13,
                              color: Color(0xff2E2E2E),
                              letterSpacing: -1),
                          ),
                          Text("${receipt.totalBill} Rs", style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Color(0xff000000),
                              letterSpacing: -1
                          ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.032),
                      DottedLine(
                        dashLength: 6,
                        dashGapLength: 4,
                        lineThickness: 1,
                        dashColor: Colors.grey,
                      ),
                      SizedBox(height: height * 0.033),

                      /// Reference
                      Text(
                        "Reference: ${receipt.reference}",
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff2E2E2E),
                          letterSpacing: -1,
                        ),
                      ),
                    ],
                  ),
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
                  child: Text("Share",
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
                  child: Text("Download",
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

  Widget _row(String title, String value, double width, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: width * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: width * 0.038,
                  fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontSize: width * 0.038,
                  fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );


  }
}
class CustomZigZagClipper extends CustomClipper<Path> {
  final double zigzagHeight;
  final double zigzagWidth;
  final double cornerRadius;
  final List<double> cutPositions; // 👈 multiple cut Y positions

  CustomZigZagClipper({
    this.zigzagHeight = 6,
    this.zigzagWidth = 20,
    this.cornerRadius = 16,
    required this.cutPositions,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    // 🔹 Top left rounded corner
    path.moveTo(0, cornerRadius);
    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    // 🔹 Top edge
    path.lineTo(size.width - cornerRadius, 0);

    // 🔹 Top right rounded corner
    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);

    // 🔹 Right edge cuts
    for (var cutY in cutPositions) {
      path.lineTo(size.width, cutY - zigzagWidth);
      path.lineTo(size.width - zigzagHeight, cutY);
      path.lineTo(size.width, cutY + zigzagWidth);
    }

    // 🔹 Continue to bottom-right corner
    path.lineTo(size.width, size.height - cornerRadius);
    path.quadraticBezierTo(
        size.width, size.height, size.width - cornerRadius, size.height);

    // 🔹 Bottom edge zigzag
    for (double x = size.width - cornerRadius;
    x > cornerRadius;
    x -= zigzagWidth) {
      path.lineTo(x - zigzagWidth / 2, size.height - zigzagHeight);
      path.lineTo(x - zigzagWidth, size.height);
    }

    // 🔹 Bottom left rounded corner
    path.quadraticBezierTo(0, size.height, 0, size.height - cornerRadius);

    // 🔹 Left edge cuts
    for (var cutY in cutPositions.reversed) {
      path.lineTo(0, cutY + zigzagWidth);
      path.lineTo(zigzagHeight, cutY);
      path.lineTo(0, cutY - zigzagWidth);
    }

    // 🔹 Back to top-left
    path.lineTo(0, cornerRadius);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;
}





