import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/models/settings.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final List<SettingsModel> settinglist = [
    SettingsModel(
      name: "Account Settings",
    ),
    SettingsModel(
      name: "Account Settings",
    ),
    SettingsModel(
      name: "Account Settings",
    ),
    SettingsModel(
      name: "Account Settings",
    ),
    SettingsModel(
      name: "Account Settings",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Header Section
          Container(
            height: height * 0.25,
            width: double.infinity,
            color: const Color(0xffEEF0F6),
            padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Profile",
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xff121212),
                        letterSpacing: -1,
                      ),
                    ),
                    const Icon(Icons.more_vert, size: 24, color: Colors.black),
                  ],
                ),
                SizedBox(height: height * 0.02),

                // Inner White Profile Card
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(width * 0.04),
                  decoration: BoxDecoration(
                    color: const Color(0xffFFFFFF),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        radius: 40,
child: Image.asset("assets/images/profileimage-2_question.png",width: 60,
fit: BoxFit.cover,),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Muhammad Wajahat",
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff121212),
                              letterSpacing: -0.5,
                            ),
                          ),
                          SizedBox(height: height * 0.006),
                          Text(
                            "mwajahat.038@gmail.com",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xffFF5934),
                              letterSpacing: -0.3,
                            ),
                          ),
                          SizedBox(height: height * 0.006),
                          Text(
                            "+44 647886434",
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xff121212),
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
Image.asset("assets/images/Vector.png",width: 20.5,)
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height*0.020,),
          Expanded(
            child: ListView.builder(
              itemCount: settinglist.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(left: width*0.040,right: width*0.040),
                  child: Container(
                    margin: EdgeInsets.only(bottom: height * 0.015),
                    decoration: BoxDecoration(
                      color: Color(0xffEEF0F6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      title: Text(
                        settinglist[index].name.toString(),
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color:  Color(0xff121212),
                        ),
                      ),
                      trailing:  Icon(
                        Icons.keyboard_arrow_right_outlined,
                        color: Color(0xffADADAF),
                      ),
                      onTap: () {
                        // Handle navigation or action
                      },
                    ),
                  ),
                );
              },
          ),
          ),
        ],
      ),
    );
  }
}
