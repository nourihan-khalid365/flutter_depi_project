import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/completeorder.dart';
import 'package:flutter_application_projectdepi1/screens/credit.dart';
import 'package:flutter_application_projectdepi1/screens/editprofile.dart';
import 'package:flutter_application_projectdepi1/screens/editprofile2.dart';
import 'package:flutter_application_projectdepi1/screens/orderdetails.dart';
//import 'package:flutter_application_projectdepi1/screens/popup.dart';

//import 'package:flutter_application_projectdepi1/screens/onBoarding3.dart';
import 'package:flutter_application_projectdepi1/screens/process2.dart';
import 'package:flutter_application_projectdepi1/screens/process3.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:
          const Size(428, 926), // المقاسات الأصلية من التصميم (مثلاً iPhone X)
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: Step2Screen(),
    );
  }
}
