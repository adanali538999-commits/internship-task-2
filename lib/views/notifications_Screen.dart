import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/models/notifications.dart';

class NotificationsScreen extends StatelessWidget {
  NotificationsScreen({super.key});

  List<NotificationsModel> cartItems = [
  NotificationsModel(
  title: "Flash Sale Alert!",
  image: "assets/images/notification-image.png",
  description: "Don't miss out on our one-day only flash sale! Get 20% off all Products. ",
  time: "1 Day Ago",
  ),
    NotificationsModel(
  title: "Flash Sale Alert!",
  image: "assets/images/notification-image.png",
  description: "Don't miss out on our one-day only flash sale! Get 20% off all Products. ",
  time: "1 Day Ago",
  ),
    NotificationsModel(
  title: "Flash Sale Alert!",
  image: "assets/images/notification-image.png",
  description: "Don't miss out on our one-day only flash sale! Get 20% off all Products. ",
  time: "1 Day Ago",
  ),
    NotificationsModel(
  title: "Flash Sale Alert!",
  image: "assets/images/notification-image.png",
  description: "Don't miss out on our one-day only flash sale! Get 20% off all Products. ",
  time: "1 Day Ago",
  ),
  ];

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffEEF0F6),
        leading: Padding(
          padding: EdgeInsets.only(top: height * 0.024, left: width * 0.024),
          child: IconButton(onPressed: () {
            Navigator.pop(context);}, icon: Icon(Icons.arrow_back)),
        ),
        title: Padding(
          padding: EdgeInsets.only(top: height * 0.024),
          child: Text(
            "Notifications",
            style: GoogleFonts.inter(
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: Color(0xff121212),
                letterSpacing: -1
            ),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height*0.020,),
          Divider(height: 1,color: Color(0xffEEF0F6),

          ),
          SizedBox(height: height*0.006,),
          Divider(height: 1,color: Color(0xffEEF0F6),

          ),
          SizedBox(height: height*0.020,),
    Expanded(
    child: ListView.builder(
    itemCount: cartItems.length,
    itemBuilder: (context, index) {
    final item = cartItems[index];
    return Container(
    margin: EdgeInsets.all(width * 0.02),
    padding: EdgeInsets.all(width * 0.03),
    decoration: BoxDecoration(
    color: Color(0xffEEF0F6),
    borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
    children: [
    ClipRRect(
    borderRadius: BorderRadius.circular(width * 0.05),
    child: Image.asset(
    item.image,
    height: height * 0.05,
    fit: BoxFit.cover,
    ),
    ),
    SizedBox(width: width * 0.025),
    Expanded(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Row(
      children: [
        Text(item.title,
        style: GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: Color(0xff121212),
        )),
        Spacer(),
        Text(

          item.time,

          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: Color(0xff000000).withOpacity(0.4),
          ),
          textHeightBehavior:  TextHeightBehavior(
            applyHeightToFirstAscent: false,
            applyHeightToLastDescent: false,
          ),
        ),
      ],
    ),
    Padding(
      padding: EdgeInsets.only(right: width*0.080),
      child: Text(item.description,
      style: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: Color(0xff000000).withOpacity(0.4),
      )),
    ),

    ],
    ),
    ),

    ],

    ),
    );
    }
    ),
    ),
    ],
      ),
    );
}
}

