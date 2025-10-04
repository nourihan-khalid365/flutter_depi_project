import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/process3.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_application_projectdepi1/theme/app_text_styles.dart';
import 'package:flutter_application_projectdepi1/widgets/app_button.dart';
import 'package:google_fonts/google_fonts.dart';

class Step2Screen extends StatefulWidget {
  const Step2Screen({super.key});

  @override
  State<Step2Screen> createState() => _Step2ScreenState();
}

class _Step2ScreenState extends State<Step2Screen> {
  List<CompanyModel> companies = [
    CompanyModel(
      name: "United Group Company",
      flag: "assets/flag.jpeg",
      country: "Kenya",
      price: 11100,
      rating: 3,
      hours: 4,
      description: "Sed ut perspiciatis unde omnis iste natus error...",
      logo: "assets/logo1.jpeg",
    ),
    CompanyModel(
      name: "United Group Company",
      flag: "assets/flag2.jpeg",
      country: "Ethiopia",
      price: 4200,
      rating: 5,
      hours: 8,
      description: "Sed ut perspiciatis unde omnis iste natus error...",
      logo: "assets/logo2.jpeg",
    ),
    CompanyModel(
      name: "United Group Company",
      flag: "assets/flag3.jpeg",
      country: "Philippines",
      price: 5000,
      rating: 4,
      hours: 4,
      description: "Sed ut perspiciatis unde omnis iste natus error...",
      logo: "assets/logo3.jpeg",
    ),
    CompanyModel(
      name: "United Group Company",
      flag: "assets/flag3.jpeg",
      country: "Philippines",
      price: 5000,
      rating: 4,
      hours: 4,
      description: "Sed ut perspiciatis unde omnis iste natus error...",
      logo: "assets/logo3.jpeg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FFF6),

      /// ---------- APPBAR ----------
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 180.h,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                /// Title + Steps
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Hourly Cleaning",
                        textAlign: TextAlign.start,
                        style: GoogleFonts.quicksand(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          height: 26 / 24,
                          letterSpacing: 0,
                          color: const Color(0xff5FD068),
                        ),
                      ),
                      SizedBox(height: 25.h),

                      /// Steps Row (الدواير على جنب وبعدها النص)
                      Row(
                        children: [
                          _buildStep("1", "Step 1", false),
                          SizedBox(width: 20.w),
                          _buildStep("2", "Step 2", true), // ✅ المتفعلة
                          SizedBox(width: 20.w),
                          _buildStep("3", "Step 3", false),
                        ],
                      ),
                    ],
                  ),
                ),

                /// Image
                Padding(
                  padding: EdgeInsets.only(top: 10.h),
                  child: Image.asset(
                    "assets/cleaning2.png",
                    height: 120.h,
                    width: 100.w,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      /// ---------- BODY ----------
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Filter Title
              Text(
                "Filter",
                textAlign: TextAlign.center,
                style: GoogleFonts.quicksand(
                  fontSize: 16.sp, // حجم الخط 16
                  fontWeight: FontWeight.w700, // Bold
                  height: 24 / 16, // line-height
                  letterSpacing: 0, // مفيش مسافات إضافية
                  color: Colors.black, // أو أي لون تفضله
                ),
              ),

              SizedBox(height: 10.h),

              /// Filters
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildDropdownBox("Price", width: 160.w),
                  SizedBox(width: 15.w),
                  _buildDropdownBox("Evaluation", width: 160.w),
                ],
              ),

              SizedBox(height: 16.h),

              /// ----- Expanded List -----
              Expanded(
                child: ListView.separated(
                  itemCount: companies.length,
                  separatorBuilder: (_, __) => SizedBox(height: 15.h),
                  itemBuilder: (context, index) {
                    return CompanyCard(company: companies[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      /// ---------- FIXED BUTTON ----------
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.w),
        child: AppButton(
          text: "Next",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Step3Screen()),
            );
          },
        ),
      ),
    );
  }

  /// ---- Step Widget ----
  Widget _buildStep(String number, String label, bool isActive) {
    return Row(
      children: [
        CircleAvatar(
          radius: 14.r,
          backgroundColor:
              isActive ? const Color(0xff5FD068) : Colors.grey.shade300,
          child: Text(
            number,
            style: TextStyle(color: Colors.white, fontSize: 12.sp),
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: isActive ? const Color(0xff5FD068) : Colors.grey,
          ),
        ),
      ],
    );
  }

  /// ---- Dropdown Box ----
  Widget _buildDropdownBox(String title, {double? width}) {
    return SizedBox(
      width: width, // ⬅ العرض اللي نمرره من فوق
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r), // بيضاوي زي الصورة
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: DropdownButton<String>(
          value: title,
          isExpanded: true,
          underline: const SizedBox(),
          icon: const Icon(Icons.keyboard_arrow_down, size: 18),
          style: GoogleFonts.quicksand(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
          items: [
            DropdownMenuItem(
              value: title,
              child: Text(title),
            ),
          ],
          onChanged: (_) {},
        ),
      ),
    );
  }
}

/// ----- Company Card -----
/// ----- Company Card -----
class CompanyCard extends StatelessWidget {
  final CompanyModel company;
  const CompanyCard({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ---- Row 1: Logo + Name + Price ----
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Logo (صورة أو fallback بالحرف)
              if (company.logo != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image.asset(
                    company.logo!,
                    width: 40.w,
                    height: 40.w,
                    fit: BoxFit.cover,
                  ),
                )
              else
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: Colors.green.shade100,
                  child: Text(
                    company.name[0],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                      fontSize: 18.sp,
                    ),
                  ),
                ),

              SizedBox(width: 10.w),

              /// Company info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.quicksand(
                        fontSize: 16.sp, // font-size: 16px
                        fontWeight: FontWeight.w700, // Bold
                        height: 18 / 16, // line-height = 18px ÷ 16px
                        letterSpacing: 0, // letter-spacing: 0px
                        textStyle: const TextStyle(
                          textBaseline: TextBaseline
                              .alphabetic, // leading-trim مش موجود في Flutter لكن ده أقرب
                        ),
                        color: Colors.black, // تقدر تغير اللون حسب الـ UI
                      ),
                    ),

                    SizedBox(height: 4.h),

                    /// Rating
                    Row(
                      children: List.generate(
                        5,
                        (i) => Icon(
                          i < company.rating ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 16.sp,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),

                    /// Description
                    Text(
                      company.description,
                      style: GoogleFonts.quicksand(
                        fontSize: 10.sp, // font-size: 10px
                        fontWeight: FontWeight.w500, // weight 500
                        height: 14 / 10, // line-height: 14px / font-size: 10px
                        letterSpacing: 0, // spacing 0
                        color: Colors.grey.shade600, // اللون حسب الـ design
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              /// Price
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Price",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.quicksand(
                      fontSize: 12.sp, // font-size: 14px
                      fontWeight: FontWeight.w500, // Medium
                      height: 18 / 14, // line-height = 18px
                      letterSpacing: 0, // spacing 0
                      color: Colors.grey, // اللون زي ما حاطط
                    ),
                  ),
                  Text(
                    "${company.price}",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.quicksand(
                      fontSize: 13.sp, // font-size: 20px
                      fontWeight: FontWeight.w700, // Bold
                      height: 26 / 20, // line-height = 26px ÷ 20px
                      letterSpacing: 0, // spacing 0
                      color: Colors.black, // تقدر تغير اللون حسب الـ design
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 10.h),

          /// ---- Row 2: Flag + Country + Category + Hours ----
          Row(
            children: [
              Image.asset(
                company.flag,
                width: 20.w,
                height: 14.h,
                fit: BoxFit.cover,
              ),
              SizedBox(width: 6.w),
              Text(
                company.country,
                style: GoogleFonts.quicksand(
                  fontSize: 12.sp, // font-size: 14px
                  fontWeight: FontWeight.w500, // Medium
                  height: 26 / 14, // line-height = 26px ÷ 14px
                  letterSpacing: 0, // letter-spacing: 0
                  color: Colors.black, // تقدر تغير اللون حسب الdesign
                ),
              ),
              SizedBox(width: 12.w),
              Icon(Icons.cleaning_services, size: 16.sp),
              SizedBox(width: 4.w),
              Text(
                "Hourly cleaning",
                style: GoogleFonts.quicksand(
                  fontSize: 12.sp, // font-size: 14px
                  fontWeight: FontWeight.w500, // Medium
                  height: 26 / 14, // line-height = 26px ÷ 14px
                  letterSpacing: 0, // spacing 0
                  color: Colors.black, // تقدر تغير اللون حسب الـ design
                ),
              ),
              SizedBox(width: 12.w),
              Icon(Icons.access_time, size: 16.sp),
              SizedBox(width: 4.w),
              Text(
                "${company.hours} Hours",
                style: GoogleFonts.quicksand(
                  fontSize: 12.sp, // font-size: 14px
                  fontWeight: FontWeight.w500, // Medium
                  height: 26 / 14, // line-height
                  letterSpacing: 0, // no spacing
                  color: Colors.black, // تقدر تغير اللون حسب الـ UI
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ----- Model -----
class CompanyModel {
  final String name;
  final String flag;
  final String country;
  final int price;
  final int rating;
  final int hours;
  final String description;
  final String? logo; // هنا اللوجو

  CompanyModel({
    required this.name,
    required this.flag,
    required this.country,
    required this.price,
    required this.rating,
    required this.hours,
    required this.description,
    this.logo,
  });
}
