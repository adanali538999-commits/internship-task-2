import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class AccountSettings extends StatefulWidget {
   AccountSettings({super.key});

  @override
  State<AccountSettings> createState() => _AccountSettingsState();
}

class _AccountSettingsState extends State<AccountSettings> {
  TextEditingController emailcontroller=TextEditingController();

  TextEditingController pwdcontroller=TextEditingController();

  TextEditingController fullnamecontroller=TextEditingController();

  TextEditingController shopnamecontroller=TextEditingController();

  TextEditingController shopaddresscontroller=TextEditingController();

  TextEditingController phonecontroller=TextEditingController();

   String? selectedValue;

   final List<String> options = ["Retailer", "Parchoon"];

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
                "Account Settings",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 28,
                    color: Color(0xff121212),
                    letterSpacing: -1
                ),
              ),
              SizedBox(height: height*0.006,),
              Text(
                "Please provide following details below",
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
                      hintText: "Muhammad Wajahat",
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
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
                      hintText: "3140090925",
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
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
                      hintText: "Karwaan General Store",
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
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
                    controller:shopaddresscontroller,
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "SD-21, North Nazimabad, Karachi",
                      hintStyle: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                        letterSpacing: -1,
                      ),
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
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            decoration: BoxDecoration(
              color: Color(0xffEEF0F6),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(style: BorderStyle.none),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: selectedValue,
                hint: Text(
                  "Select Type",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black.withOpacity(0.5),
                  ),
                ),
                isExpanded: true,
                items: options.map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(
                      value,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color:  Color(0xff121212),
                        letterSpacing: -1
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedValue = newValue;
                  });
                },
                icon:  Icon(Icons.keyboard_arrow_down),
              ),
            ),
          ),


              SizedBox(height: height*0.030,),
            ],
          ),
        ),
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
                  child: Text("Discard",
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
                  child: Text("Save Changes",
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

