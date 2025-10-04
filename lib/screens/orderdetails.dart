import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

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
          "Order Details",
          textAlign: TextAlign.center,
          style: GoogleFonts.quicksand(
            textStyle: TextStyle(
              color: Colors.black,
              fontSize: 18.sp, // font-size: 18px
              fontWeight: FontWeight.w700, // Bold
              height: 46 / 18,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
      body: Padding(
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
                _OrderStatusWithLabel(), // ✅ Order Status مع اللابل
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
                        "your Order location",
                        style: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w500,
                          height: 16 / 10,
                          letterSpacing: 0,
                          color: Colors.white.withOpacity(0.6),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      Text(
                        "Jiddah Alexander Language School , ALS",
                        style: GoogleFonts.quicksand(
                          fontSize: 10.sp,
                          fontWeight: FontWeight.w700,
                          //eight: 16 / 12,
                          letterSpacing: 0,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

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
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20.w), // padding أكبر شوية زي التصميم
              decoration: BoxDecoration(
                color: const Color(0xffF6FAF4), // قريب من لون الخلفية في الصورة
                borderRadius: BorderRadius.circular(16.r), // زوايا ناعمة أكتر
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05), // shadow خفيف جدًا
                    blurRadius: 10, // نعومة
                    offset: const Offset(0, 4), // نزول تحت بسيط
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _priceRow("Price Order", "2500 SR"),
                  SizedBox(height: 12.h),
                  _priceRow("Tax", "250 SR"),
                  SizedBox(height: 12.h),
                  _priceRow("Discount", "100 SR", color: Colors.green),
                  SizedBox(height: 12.h),
                  _priceRow(
                    "Total Price",
                    "2650 SR",
                    isBold: true,
                    fontSize: 16,
                  ),
                ],
              ),
            )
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
        Text(
          label,
          style: GoogleFonts.quicksand(
            textStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: color ?? Colors.black,
            ),
          ),
        ),
        Text(
          value,
          style: GoogleFonts.quicksand(
            textStyle: TextStyle(
              fontSize: fontSize,
              fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
              color: color ?? Colors.black,
            ),
          ),
        ),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.quicksand(
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                color: Color(0xFFB5B5B5),
              ),
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            value,
            style: GoogleFonts.quicksand(
              textStyle: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                letterSpacing: 0,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ---- Order Status with Label ----
class _OrderStatusWithLabel extends StatelessWidget {
  const _OrderStatusWithLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Order Status",
            style: GoogleFonts.quicksand(
              textStyle: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFFB5B5B5),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 9.h),
            decoration: BoxDecoration(
              color: const Color(0xff5FD068),
              borderRadius: BorderRadius.circular(30.r),
            ),
            child: Text(
              "Done",
              style: GoogleFonts.quicksand(
                textStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
