import 'package:flutter/material.dart';
import 'package:flutter_application_projectdepi1/screens/editprofile.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_projectdepi1/theme/app_colors.dart';
import 'package:flutter_application_projectdepi1/theme/app_text_styles.dart';
import 'package:flutter_application_projectdepi1/widgets/app_button.dart';
import 'package:google_fonts/google_fonts.dart';

// استيراد الصفحة الجديدة

class Step3Screen extends StatefulWidget {
  const Step3Screen({super.key});

  @override
  State<Step3Screen> createState() => _Step3ScreenState();
}

class _Step3ScreenState extends State<Step3Screen> {
  int selectedMonthIndex = 0;
  int selectedDayIndex = 0;
  int selectedTimeIndex = 0;

  final List<String> months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec"
  ];

  final List<String> days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  final List<String> dates = ["18", "19", "20", "21", "22", "23", "24"];

  final List<String> times = [
    "11:00 AM",
    "12:00 PM",
    "1:00 PM",
    "2:00 PM",
    "3:00 PM",
    "4:00 PM",
    "5:00 PM"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9FFF6),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 250.h,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 10.0),
                            child: Text(
                              "Hourly Cleaning",
                              style: GoogleFonts.quicksand(
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xff5FD068),
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Row(
                              children: [
                                _buildStep("1", "Step 1", false),
                                SizedBox(width: 20.w),
                                _buildStep("2", "Step 2", false),
                                SizedBox(width: 20.w),
                                _buildStep("3", "Step 3", true),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Image.asset(
                        "assets/cleaning2.png",
                        height: 100.h,
                        width: 90.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// ----- Address -----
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
                          "your location",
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
                          "Please add Your address",
                          style: GoogleFonts.quicksand(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            height: 16 / 12,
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
              SizedBox(height: 10.h),

              /// ----- Number of visits -----
              Text(
                "number of visits",
                style: GoogleFonts.quicksand(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  height: 26 / 16,
                  letterSpacing: -0.36,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: DropdownButton<String>(
                  value: "2",
                  isExpanded: true,
                  underline: const SizedBox(),
                  items: ["1", "2", "3", "4"].map((v) {
                    return DropdownMenuItem(
                      value: v,
                      child: Text(v, style: AppTextStyles.body),
                    );
                  }).toList(),
                  onChanged: (_) {},
                ),
              ),
              SizedBox(height: 20.h),

              /// ----- Choose Date & Time -----
              Text(
                "Choose Date & Time",
                style: GoogleFonts.quicksand(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  height: 46 / 18,
                  letterSpacing: 0,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 12.h),

              /// ----- Choose Month -----
              SizedBox(
                height: 40.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: months.length,
                  separatorBuilder: (_, __) => SizedBox(width: 16.w),
                  itemBuilder: (context, index) {
                    final isActive = index == selectedMonthIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedMonthIndex = index;
                        });
                      },
                      child: Text(
                        months[index],
                        style: GoogleFonts.quicksand(
                          fontSize: 16.sp,
                          fontWeight:
                              isActive ? FontWeight.w700 : FontWeight.w500,
                          color: isActive ? Colors.black : Colors.grey,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20.h),

              /// ----- Choose Date -----
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(days.length, (index) {
                  final isActive = index == selectedDayIndex;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedDayIndex = index;
                      });
                    },
                    child: _buildDateBox(days[index], dates[index], isActive),
                  );
                }),
              ),
              SizedBox(height: 20.h),

              /// ----- Choose Time -----
              Text(
                "Choose Time",
                style: GoogleFonts.quicksand(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  height: 26 / 18,
                  letterSpacing: 0,
                  color: const Color(0xffB5B5B5),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 12.h),
              SizedBox(
                height: 60.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: times.length,
                  separatorBuilder: (_, __) => SizedBox(width: 12.w),
                  itemBuilder: (context, index) {
                    final isActive = index == selectedTimeIndex;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTimeIndex = index;
                        });
                      },
                      child: _buildTimeBox(times[index], isActive),
                    );
                  },
                ),
              ),
              SizedBox(height: 40.h),

              /// ----- Next Button -----
              AppButton(
                text: "Next",
                onPressed: () {
                  final chosenMonth = months[selectedMonthIndex];
                  final chosenDay = days[selectedDayIndex];
                  final chosenDate = dates[selectedDayIndex];
                  final chosenTime = times[selectedTimeIndex];

                  debugPrint(
                      "اختيارك: $chosenMonth $chosenDay $chosenDate $chosenTime");

                  showDialog(
                    context: context,
                    builder: (context) => const ReviewDialog(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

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

  Widget _buildDateBox(String day, String date, bool isActive) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryGreen : Colors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          if (day.isNotEmpty)
            Text(
              day,
              style: AppTextStyles.body.copyWith(
                color: isActive ? Colors.white : Colors.grey,
              ),
            ),
          if (date.isNotEmpty) ...[
            SizedBox(height: 4.h),
            Text(
              date,
              style: AppTextStyles.title.copyWith(
                fontSize: 16.sp,
                color: isActive ? Colors.white : Colors.black,
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _buildTimeBox(String time, bool isActive) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryGreen : Colors.white,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        time,
        style: AppTextStyles.body.copyWith(
          color: isActive ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}

/// ----- Review Dialog -----
class ReviewDialog extends StatelessWidget {
  const ReviewDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primaryGreen.withOpacity(0.1),
              radius: 30.r,
              child: Icon(Icons.refresh,
                  color: AppColors.primaryGreen, size: 30.sp),
            ),
            SizedBox(height: 16.h),
            Text(
              "Your request is under review",
              style: GoogleFonts.quicksand(
                fontSize: 18.sp,
                fontWeight: FontWeight.w700,
                height: 28 / 18,
                letterSpacing: -0.4,
                color: const Color(0xFF1B1D21),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.h),
            Text(
              "A confirmation message will be sent when your offer is accepted\n by the company",
              style: GoogleFonts.quicksand(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                height: 24 / 14,
                letterSpacing: -0.3,
                color: Color(0xffB5B5B5),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            AppButton(
              text: "Home",
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 10.h),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const CompanyDetailsScreen(), //للربط فقط
                  ),
                );
              },
              child: Text(
                "Cancel",
                style: GoogleFonts.quicksand(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  height: 24 / 14,
                  letterSpacing: -0.3,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
