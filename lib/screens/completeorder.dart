import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/orderdetails.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CompleteOrderScreen extends StatelessWidget {
  const CompleteOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          "Complete Order",
          textAlign: TextAlign.center,
          style: GoogleFonts.quicksand(
            textStyle: TextStyle(
              color: Colors.black,
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              height: 46 / 18,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---- Title ----
            Text(
              "My Order Details",
              style: GoogleFonts.quicksand(
                textStyle: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  height: 46 / 18,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 12.h),

            /// ---- Details ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _DetailItem(label: "Name of Order", value: "Hourly Cleaning"),
                _DetailItem(label: "Date of Order", value: "22/7/2020"),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _DetailItem(label: "Code of Order", value: "25ds458126fs5dha"),
                _DetailItem(label: "Company", value: "United Group Company"),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _DetailItem(
                  label: "Details Order",
                  value: "1 Filipino Worker Under Contract",
                ),
                _OrderStatusWithLabel(),
              ],
            ),
            SizedBox(height: 20.h),

            /// ---- Location ----
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: const Color(0xff4B8673),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 25.r,
                    backgroundColor: const Color(0xffFFFFFF),
                    child: Icon(
                      Icons.location_on,
                      color: const Color(0xffF2C94C),
                      size: 20.sp,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Your Order Location",
                        style: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          height: 16 / 10,
                          color: Colors.white.withOpacity(0.6),
                        ),
                      ),
                      Text(
                        "Jiddah Alexander Language School , ALS",
                        style: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            /// ---- Payment Methods ----
            Text(
              "Payment Methods",
              style: GoogleFonts.quicksand(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 12.h),

            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: const Color(0xffF9FFF7),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Cash",
                      style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w500, color: Colors.grey)),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: const Color(0xffE8F9F1),
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    child: Text(
                      "Debit Card",
                      style: GoogleFonts.quicksand(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff161616),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),

            /// ---- Visa Card (Gradient Style) ----
            Container(
              width: double.infinity,
              height: 180.h,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff4BC0C8),
                    Color(0xffC779D0),
                    Color(0xffFEAC5E)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// VISA text
                  Text(
                    "VISA",
                    style: GoogleFonts.quicksand(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),

                  /// Card number
                  Text(
                    "8700 - XXXX - XXXX - 9830",
                    style: GoogleFonts.quicksand(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  /// Name + Expiry row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Abdul Aziz Al-Qahtany",
                        style: GoogleFonts.quicksand(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Valid Thru 11/25",
                        style: GoogleFonts.quicksand(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            SizedBox(height: 12.h),

            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    "assets/r.png",
                    width: 22,
                    height: 22,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "Add New Card",
                    style: GoogleFonts.quicksand(
                      color: const Color(0xff5FD068),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            /// ---- Notes ----
            Text(
              "Leave notes",
              style: GoogleFonts.quicksand(
                  fontSize: 16.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8.h),
            Container(
              width: 389.w,
              height: 160.h,
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: const Color(0xffF9FFF6),
                border: Border.all(color: Colors.grey.shade300, width: 1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: TextField(
                maxLines: null,
                expands: true,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Your notes",
                  contentPadding: EdgeInsets.only(left: 8.w),
                  hintStyle: GoogleFonts.quicksand(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                    height: 26 / 16,
                    letterSpacing: -0.36,
                    color: const Color(0xFFB5B5B5),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16.h),

            /// ---- Coupon ----
            Text(
              "Add Coupon",
              style: GoogleFonts.quicksand(
                  fontSize: 14.sp, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
              decoration: BoxDecoration(
                color: const Color(0xffF9FFF6),
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Labor 2022",
                      style: GoogleFonts.quicksand(
                          fontWeight: FontWeight.w600, fontSize: 14.sp)),
                  const Icon(Icons.check_circle, color: Colors.green),
                ],
              ),
            ),
            SizedBox(height: 30.h),

            /// ---- Price Section ----
            Text(
              "Price",
              style: GoogleFonts.quicksand(
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 15.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: const Color(0xffF6FAF4),
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _priceRow("Price Order", "2500 SR"),
                  SizedBox(height: 16.h),
                  _priceRow("Tax", "250 SR"),
                  SizedBox(height: 16.h),
                  _priceRow("Discount", "100 SR", color: Colors.green),
                  SizedBox(height: 16.h),
                  _priceRow(
                    "Total Price",
                    "2650 SR",
                    isBold: true,
                    fontSize: 16,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            /// ---- Pay Button ----
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const OrderDetailsScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff5FD068),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r)),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  "Pay",
                  style: GoogleFonts.quicksand(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ---- Price Row Widget ----
  static Widget _priceRow(String label, String value,
      {bool isBold = false, double fontSize = 14, Color? color}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: GoogleFonts.quicksand(
                fontSize: fontSize,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
                color: color ?? Colors.black)),
        Text(value,
            style: GoogleFonts.quicksand(
                fontSize: fontSize,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
                color: color ?? Colors.black)),
      ],
    );
  }
}

/// ---- Reusable Detail Item ----
class _DetailItem extends StatelessWidget {
  final String label;
  final String value;
  const _DetailItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label,
            style: GoogleFonts.quicksand(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFB5B5B5))),
        SizedBox(height: 2.h),
        Text(value,
            style: GoogleFonts.quicksand(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: Colors.black)),
      ]),
    );
  }
}

/// ---- Order Status ----
class _OrderStatusWithLabel extends StatelessWidget {
  const _OrderStatusWithLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Order Status",
            style: GoogleFonts.quicksand(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFB5B5B5))),
        SizedBox(height: 4.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 9.h),
          decoration: BoxDecoration(
              color: const Color(0xff5FD068),
              borderRadius: BorderRadius.circular(30.r)),
          child: Text("Done",
              style: GoogleFonts.quicksand(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700)),
        ),
      ]),
    );
  }
}

/// ---- OrderDetailsScreen ----
