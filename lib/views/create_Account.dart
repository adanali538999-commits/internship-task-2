import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/login_Screen.dart';

class CreateAccount extends StatelessWidget {
   CreateAccount({super.key});

   TextEditingController emailcontroller=TextEditingController();
   TextEditingController pwdcontroller=TextEditingController();
   TextEditingController fullnamecontroller=TextEditingController();
   TextEditingController shopnamecontroller=TextEditingController();
   TextEditingController shopaddresscontroller=TextEditingController();
   TextEditingController phonecontroller=TextEditingController();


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
        body:  SingleChildScrollView(
        child: Padding(
        padding:EdgeInsets.only(right: width*0.035,left: width*0.070),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    SizedBox(height: height*0.030,),
    Text(
    "Create Account",
    style: GoogleFonts.inter(
    fontWeight: FontWeight.w700,
    fontSize: 28,
    color: Color(0xff121212),
    letterSpacing: -1
    ),
    ),
    SizedBox(height: height*0.006,),
    Text(
    "Please provide following details to create an account",
    style: GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 15,
    letterSpacing: -1,
    color: Color(0xff949494),
    ),
    ),
    SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller: fullnamecontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              label:  Text(
                  "Full Name",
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


      SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller: phonecontroller,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              border: InputBorder.none,

              prefixIcon:  Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      "assets/images/pakistan-flag.png",
                      width: 24,
                    ),
                     SizedBox(width: width*0.016),
                    Text(
                      "+92",
                      style: GoogleFonts.inter(
                        color:  Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
                    ),
                  ],
                ),

              label: Padding(
                padding: EdgeInsets.only(left: width*0.028,top: height*0.012,bottom: height*0.012),
                child: Text(
                  "3140090925",
                  style: GoogleFonts.inter(
                    color: Color(0xff121212),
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
      SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller: shopnamecontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              label:  Text(
                  "Shop Name",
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


      SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller: emailcontroller,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              border: InputBorder.none,
              label:  Text(
                  "Email",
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

      SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller:shopaddresscontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              suffixIcon: Icon(Icons.location_on_outlined),
              suffixIconColor: Color(0xff121212),
              label: Text(
                  "Shop Address",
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


      SizedBox(height: height*0.030,),
      Container(

        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10),
          // border: Border.all(   color: Color(0xffEEF0F6),
          //width: 1
        ),

        child: Padding(
          padding:  EdgeInsets.only(left: width*0.040, right: width*0.008),
          child: TextField(
            controller: pwdcontroller,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              label:  Text(
                  "Password",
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
      SizedBox(height: height*0.075,),
      Container(
        height: height*0.08,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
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
      SizedBox(height: height*0.012,),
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
              child: Text("Already have an account?",style: GoogleFonts.inter(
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
