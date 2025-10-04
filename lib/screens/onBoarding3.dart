import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/forget_password.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_application_projectdepi1/widgets/app_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // الصورة
              Image.asset(
                'assets/onboarding.jpeg',
                height: 291.h,
                width: 390.w,
                fit: BoxFit.contain,
              ),

              // العنوان
              Text(
                'All In One Place',
                style: GoogleFonts.quicksand(
                  fontSize: 34.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkGrey,
                  height: 46 / 34,
                ),
                textAlign: TextAlign.center,
              ),

              // الوصف
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Text(
                  'We have all the household services you need on a daily basis with easy access',
                  style: GoogleFonts.quicksand(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    height: 26 / 16,
                    color: AppColors.lightGrey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              // الـ Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(isActive: false),
                  _buildDot(isActive: false),
                  _buildDot(isActive: true),
                ],
              ),

              // زر Enter
              AppButton(
                text: 'Enter',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ForgetPassword()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDot({required bool isActive}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      height: 10.h,
      width: isActive ? 20.w : 10.w,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFF5DF99) : Colors.grey[300],
        borderRadius: BorderRadius.circular(10.r),
      ),
    );
  }
}
