import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/reset_password.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_application_projectdepi1/theme/app_text_styles.dart';
import 'package:flutter_application_projectdepi1/widgets/app_button.dart';
import 'package:flutter_application_projectdepi1/widgets/custom_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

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
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Text('Forget Password', style: AppTextStyles.heading)),
              SizedBox(height: 30.h),
              Center(
                child: Text(
                  'Enter your Phone Number \nto reset password',
                  style: AppTextStyles.subtitle,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 30.h),
              Padding(
                padding: EdgeInsets.only(left: 5.w, bottom: 10.h),
                child: Text('Phone', style: AppTextStyles.label),
              ),
              CustomTextField(
                hint: "5621458571",
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 40.h),
              AppButton(
                text: 'Reset Password',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ResetPassword()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
