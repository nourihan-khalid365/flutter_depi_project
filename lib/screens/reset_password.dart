import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_application_projectdepi1/theme/app_text_styles.dart';
import 'package:flutter_application_projectdepi1/widgets/app_button.dart';
import 'package:flutter_application_projectdepi1/widgets/custom_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 30.sp, color: AppColors.darkGrey),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Text('Reset Password', style: AppTextStyles.heading)),
              SizedBox(height: 20.h),
              Center(
                child: Text(
                  'Create a strong and secured \nnew password',
                  style: AppTextStyles.subtitle,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 30.h),
              Text('Password', style: AppTextStyles.label),
              SizedBox(height: 10.h),
              CustomTextField(
                hint: "Enter your password",
                isPassword: true,
              ),
              SizedBox(height: 20.h),
              Text('Confirm Password', style: AppTextStyles.label),
              SizedBox(height: 10.h),
              CustomTextField(
                hint: "Enter your confirm password",
                isPassword: true,
              ),
              SizedBox(height: 50.h),
              AppButton(
                text: 'Save Password',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
