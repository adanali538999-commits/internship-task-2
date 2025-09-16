import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/onbroading_Screens.dart';
//import 'package:internship_task_1/views/onBroading_Screens.dart';

class SplashScreen extends StatefulWidget {
  SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
   Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => OnbroadingScreens()),
      );
    });
  }

  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffFF5934),
      ),
      backgroundColor: Color(0xffFF5934),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(height: height * 0.340),
          Center(
            child: Text(
              "Dokan",
              textHeightBehavior: TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
            ),
              style: GoogleFonts.kronaOne(
                fontWeight: FontWeight.w400,
               // fontSize: width * 0.022,
                fontSize: 46,
                letterSpacing: -4,
                height: 1,
                color: Color(0xffFFFFFF),
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.only(left: width*0.421,),
            child: Transform.translate(
              offset:  Offset(0, -11),
            child: Text(
              "Retailer App",
              textHeightBehavior:  TextHeightBehavior(
                applyHeightToFirstAscent: false,
                applyHeightToLastDescent: false,
              ),
              style: GoogleFonts.kronaOne(
                fontWeight: FontWeight.w500,
               fontSize: 18,
                letterSpacing: -1,
                height: 1,
                color: Color(0xffFFFFFF),
              ),
            ),
          ),
          ),
          SizedBox(height: height*0.366,),
          Center(
            child: Padding(
              padding:  EdgeInsets.only(bottom: height*0.024,),
              child: Text(
                "Sky Pulse Solution",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize:16,
                  letterSpacing: 0,
                  color: Color(0xffFFFFFF),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}
