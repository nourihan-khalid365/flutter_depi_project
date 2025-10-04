import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/completeorder.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class MyWalletScreen extends StatelessWidget {
  const MyWalletScreen({super.key});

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
        centerTitle: true,
        title: Text(
          "My Wallet",
          style: GoogleFonts.quicksand(
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            height: 18 / 18,
            letterSpacing: 0,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(top: 28.h, left: 26.w, right: 28.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---- Balance Card ----
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 4, right: 30, bottom: 4, left: 30),
              decoration: BoxDecoration(
                color: const Color(0xff417A69),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined,
                      color: Colors.white, size: 30),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 4.0, bottom: 2, right: 8, left: 6),
                        child: Text(
                          "My Balance",
                          style: GoogleFonts.quicksand(
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFFDFDFDF),
                              letterSpacing: -0.36,
                              height: 26 / 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Padding(
                        padding: const EdgeInsets.only(left: 25.0),
                        child: Text(
                          "100 SR",
                          style: GoogleFonts.quicksand(
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: -0.36,
                              height: 26 / 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 50.h),

            /// ---- Transactions ----
            _buildTransactionCard(
              context: context,
              title: "Add To Wallet",
              subtitle: "100 SR have been added to your balance",
              time: "2 hr",
              color: const Color(0xff5FD068),
            ),
            SizedBox(height: 25.h),
            _buildTransactionCard(
              context: context,
              title: "Wallet Discount",
              subtitle: "100 SR have been wallet discount",
              time: "2 hr",
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  /// ---- Transaction Card Widget ----
  Widget _buildTransactionCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String time,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        if (title == "Add To Wallet") {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CompleteOrderScreen()),
          );
        }
      },
      child: Container(
        padding: EdgeInsets.all(35.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Left Side (Status Tag + Text)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      title,
                      style: GoogleFonts.quicksand(
                        textStyle: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          height: 18 / 12,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    subtitle,
                    style: GoogleFonts.quicksand(
                      textStyle: TextStyle(
                        color: Colors.grey[700],
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        height: 24 / 14,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Right Side (Time)
            Text(
              time,
              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
            ),
          ],
        ),
      ),
    );
  }
}
