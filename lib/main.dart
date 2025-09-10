import 'package:flutter/material.dart';
import 'package:internship_task_2/views/account_Settings.dart';
import 'package:internship_task_2/views/cart_Details_Screen.dart';
import 'package:internship_task_2/views/category_product_Screen.dart';
import 'package:internship_task_2/views/checkout_Screen.dart';
import 'package:internship_task_2/views/create_Account.dart';
import 'package:internship_task_2/views/home_Page.dart';
import 'package:internship_task_2/views/login_Screen.dart';
import 'package:internship_task_2/views/no_Data_Found.dart';
import 'package:internship_task_2/views/notifications_Screen.dart';
import 'package:internship_task_2/views/onbroading_Screens.dart';
import 'package:internship_task_2/views/order_Completed.dart';
import 'package:internship_task_2/views/order_Confirmed.dart';
import 'package:internship_task_2/views/order_Details.dart';
import 'package:internship_task_2/views/order_Placed_Screen.dart';
import 'package:internship_task_2/views/order_Tabbar.dart';
import 'package:internship_task_2/views/product_Details.dart';
import 'package:internship_task_2/views/profile_Screen.dart';
import 'package:internship_task_2/views/saved_Favorite_Screen.dart';
import 'package:internship_task_2/views/splash_Screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:ReceiptScreen(),
    );
  }
}
