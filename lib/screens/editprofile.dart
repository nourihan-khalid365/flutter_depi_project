import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/editprofile2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_projectdepi1/theme/app_text_styles.dart';
import 'package:google_fonts/google_fonts.dart';

class CompanyDetailsScreen extends StatelessWidget {
  const CompanyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FFF6),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Company",
          style: AppTextStyles.title.copyWith(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ----- Company Info -----
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Logo (اضفنا GestureDetector هنا)
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CompanyDetailsScreen2(),
                        ),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10.0),
                        child: Image.asset(
                          "assets/noback.png",
                          height: 100.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  /// Company name
                  Text(
                    "United Group Company",
                    style: GoogleFonts.quicksand(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      height: 18 / 22,
                      letterSpacing: 0,
                      textStyle: const TextStyle(
                        textBaseline: TextBaseline.alphabetic,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 8.h),

                  /// Rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      SizedBox(width: 4.w),
                      Text(
                        "4.5",
                        style: GoogleFonts.quicksand(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w700,
                          height: 18 / 18,
                          letterSpacing: 0,
                          textStyle: const TextStyle(
                            color: Colors.black,
                          ),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),

                  /// Description
                  Text(
                    "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium . Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.",
                    style: GoogleFonts.quicksand(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                      height: 24 / 16,
                      letterSpacing: 0,
                      color: const Color(0xFF9E9E9E),
                    ),
                    textAlign: TextAlign.start,
                  )
                ],
              ),
            ),

            SizedBox(height: 20.h),

            /// ----- Comments Section -----
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Comments Title
                  Text(
                    "Comments",
                    style: GoogleFonts.quicksand(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      height: 18 / 16,
                      letterSpacing: 0,
                      textStyle: const TextStyle(
                        color: Colors.black,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 30.h),

                  /// Comments List
                  _buildComment(
                    "Ahmed Ali",
                    "22/7/2022",
                    "assets/user1.jpeg",
                    "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremqu",
                  ),
                  SizedBox(height: 12.h),
                  _buildComment(
                    "Amr Said",
                    "22/7/2022",
                    "assets/user2.jpeg",
                    "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremqu",
                  ),
                  SizedBox(height: 70.h),

                  /// Add Comment
                  Text(
                    "Add Comment",
                    style: GoogleFonts.quicksand(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.normal,
                      height: 26 / 16,
                      letterSpacing: -0.36,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.start,
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    height: 60.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FFF6),
                      borderRadius: BorderRadius.circular(8.r),
                      border: Border.all(
                        color: const Color(0xFFDFDFDF),
                        width: 1,
                      ),
                    ),
                    alignment: Alignment.centerLeft,
                    child: TextField(
                      textAlign: TextAlign.start,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 24.w, vertical: 20.h),
                        hintText: "Add Your Comment",
                        hintStyle: GoogleFonts.quicksand(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w500,
                          height: 26 / 16,
                          letterSpacing: -0.36,
                          color: const Color(0xFFB5B5B5),
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ----- Comment Widget -----
  Widget _buildComment(
      String name, String date, String avatar, String comment) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage(avatar),
          radius: 20.r,
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Name + Date
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: GoogleFonts.quicksand(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.normal,
                      height: 18 / 14,
                      letterSpacing: 0,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    date,
                    style: GoogleFonts.quicksand(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w400,
                      fontStyle: FontStyle.normal,
                      height: 14 / 12,
                      letterSpacing: 0,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                comment,
                style: GoogleFonts.quicksand(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.normal,
                  height: 24 / 14,
                  letterSpacing: 0,
                  color: const Color(0x80000000),
                ),
                textAlign: TextAlign.start,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
