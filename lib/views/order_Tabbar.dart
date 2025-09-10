import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:internship_task_2/views/order_Completed.dart';

class OrderTabbar extends StatefulWidget {
   OrderTabbar({super.key});

  @override
  State<OrderTabbar> createState() => _OrderTabbarState();
}

class _OrderTabbarState extends State<OrderTabbar> with SingleTickerProviderStateMixin {
   late TabController _tabController;

   @override
   void initState() {
     super.initState();
     _tabController = TabController(length: 4, vsync: this);
   }
   @override
   void dispose() {
     _tabController.dispose();
     super.dispose();
   }

  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
        backgroundColor: Colors.white,
        title:  Padding(
        padding:  EdgeInsets.only(top: height*0.020),
    child: Center(
    child: Text(
    "Orders",
    style: GoogleFonts.inter(
    fontWeight: FontWeight.w700,
    fontSize: 24,
    color: Color(0xff121212),
    letterSpacing: -1
    ),
    textAlign: TextAlign.center,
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
      Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05),
        height: height * 0.08,
        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),

          borderRadius: BorderRadius.circular(10),
        ),

        child: TabBar(
          controller: _tabController,
          labelStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
          labelColor: Color(0xffFF5934),
          unselectedLabelColor: Color(0xff121212),
          indicator: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          dividerColor: Colors.transparent,
          indicatorColor: Colors.transparent,
          indicatorPadding: EdgeInsets.symmetric(
            vertical: height * 0.008,
            horizontal: width * 0.008,
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          tabs: [
            Tab(text: "Pending"),
            Tab(text: "Completed"),
            Tab(text: "Cancelled"),
            Tab(text: "Processed"),
          ],
        ),
      ),
      Expanded(
        child: TabBarView(
          controller: _tabController,
          children: [
            Center(child: Text("Pending Orders")),
            OrderCompleted(),
            Center(child: Text("Cancelled Orders")),
            Center(child: Text("Processed Orders")),
          ],
        ),
      ),
    ],
    ),
    );
  }
}
