import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/create_Account.dart';
import 'package:internship_task_2/views/login_Screen.dart';

import '../models/onbroading.dart';

class OnbroadingScreens extends StatelessWidget {
   OnbroadingScreens({super.key});

   final List<Onbroading> onbroadlist = [
     Onbroading(
       topimage: "assets/images/onbroading-1.png",

       description:
       "We make shopping for your business easier than ever before",
     ),
     Onbroading(
       topimage:"assets/images/onbroading-2.png",

       description:"Our app offers extensive product listings"
     ),
     Onbroading(
       topimage:"assets/images/onbroading-3.png",

       description:"Our ordering system is user-friendly"
     ),
     Onbroading(
       topimage:"assets/images/onbroading-4.png",

       description:"Find everything you need to keep your business running smoothly"
     ),
     Onbroading(
       topimage:"assets/images/onbroading-5.png",

       description:"Start shopping now and experience the convenience!"
     ),
   ];
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 200,
        backgroundColor: Color(0xffEEF0F6),
        title:
         Column(
           crossAxisAlignment: CrossAxisAlignment.start,

              children: [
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
          ],
          ),
        ),
body: SingleChildScrollView(
  child: Padding(
    padding:  EdgeInsets.only(right: width*0.060, left: width*0.060 ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height*0.030,),
        RichText(
          text: TextSpan(
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 28,
              color: Color(0xff121212),
              letterSpacing: -1,
            ),
            children: [
              TextSpan(text: "Welcome to "),
              TextSpan(
                text: "Dokan!",
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 28,
                  color: Color(0xff121212),
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
        ),
    ListView.builder(
      itemCount: onbroadlist.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      //padding: EdgeInsets.symmetric(horizontal: width * 0.07),
      itemBuilder: (context, index) {
        return Padding(
          padding:  EdgeInsets.only(right: width*0.020),
          child: Container(
            width: width*0.375,
  
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height*0.024,),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(onbroadlist[index].topimage.toString(),width: 28,),
            SizedBox(width: width*0.040,),
                            Expanded(
                              child: Text(
                                onbroadlist[index].description.toString(),
                                style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15,
                                  color: Color(0xff949494),
                                  letterSpacing: -1
                                ),
  
                              ),
                            ),
                          ],
                        ),
  
                SizedBox(height: height * 0.024),
  
              ],
            ),
          ),
        );
      },
    ),
        SizedBox(height: height*0.060,),
        Container(
          height: height*0.08,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
            }
            ,
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xffFF5934),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text("Create Account",style: GoogleFonts.inter(
              fontWeight: FontWeight.w500,
              fontSize: 15,
              letterSpacing: -1,
              color: Color(0xffFFFFFF),
  
            ),
            ),
          ),
        ),
        SizedBox(height: height*0.022,),
        Container(
          height: height*0.1,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(10),
           color: Colors.white,
           border: Border.all(
             color: Color(0xff0000001A).withOpacity(0.1),

           ),
         ),
          child:
          Column(
            children: [
              SizedBox(height: height*0.015,),
              Center(
                child: Text("Have an account?",style: GoogleFonts.inter(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  letterSpacing: -1,
                  color: Color(0xffBDBDBD),

                ),
                  textHeightBehavior:  TextHeightBehavior(
                    applyHeightToFirstAscent: false,
                    applyHeightToLastDescent: false,
                  ),
                ),

              ),
              Center(
                child: Padding(
                  padding:  EdgeInsets.only(top:height*0.005, ),
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                    },
                    child: Text("Login",style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      letterSpacing: -1,
                      color: Color(0xffFF5934),

                    ),
                      textHeightBehavior:  TextHeightBehavior(
                        applyHeightToFirstAscent: false,
                        applyHeightToLastDescent: false,
                      ),
                    ),
                  ),
                ),

              ),
              SizedBox(height: height*0.015,),
            ],
          ),
        ),
        SizedBox(height: height*0.030,),
      ],
    ),
  ),
),
    );
  }
}
