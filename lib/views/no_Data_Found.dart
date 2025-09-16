import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NoDataFound extends StatelessWidget {
   NoDataFound({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xffEEF0F6),
      appBar: AppBar(
        backgroundColor: Color(0xffEEF0F6),
        leading: Padding(
          padding: EdgeInsets.only(top: height * 0.024, left: width * 0.024),
          child: IconButton(onPressed: () {
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back)),
        ),
      ),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height*0.207,),
          Center(child: Image.asset("assets/images/cloud.png",width: 180,),),
          SizedBox(height: height*0.020,),

          Center(
            child: Text(
              "No Data Found",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: Color(0xff000000).withOpacity(0.87),
                  letterSpacing: -1
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Center(
            child: Text(
              "Please add or import data first",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Color(0xff121212).withOpacity(0.4),
                  letterSpacing: -1
              ),
              textAlign: TextAlign.center,
            ),
          ),

        ],
      ),
    );
  }
}
