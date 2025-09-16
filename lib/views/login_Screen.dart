import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/create_Account.dart';
import 'package:internship_task_2/views/home_Page.dart';

class LoginScreen extends StatelessWidget {
   LoginScreen({super.key});

   TextEditingController emailcontroller=TextEditingController();
   TextEditingController pwdcontroller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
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
          padding:EdgeInsets.only(right: width*0.070,left: width*0.070),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height*0.030,),
             Text(
                "Login",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 28,
                    color: Color(0xff121212),
                    letterSpacing: -1
                ),
              ),
                SizedBox(height: height*0.006,),
                Text(
                  "Please enter the email and password associated with your account.",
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
                SizedBox(height: height*0.279,),
                Container(
                  height: height*0.08,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                    }
                    ,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xffFF5934),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text("Login",style: GoogleFonts.inter(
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
                        child: Text("Don't have an account?",style: GoogleFonts.inter(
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
                              Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                            },
                            child: Text("Create Account",style: GoogleFonts.inter(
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
