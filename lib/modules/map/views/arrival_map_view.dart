import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/widgets/botton_nav/custom_bottom_nav_bar.dart';
import 'package:wattroute/widgets/common/gradient_button.dart';
import '../controllers/arrival_map_controller.dart';

class ArrivalMapView extends GetView<ArrivalMapController> {
  const ArrivalMapView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF081A1E),
      body: Stack(children: [_topBar(), _jobChip(), _bottomSheet()]),
      // bottomNavigationBar: CustomBottomNavBar(currentIndex: 1),
    );
  }

  // ================= TOP BAR =================
  Widget _topBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _iconBtn(Icons.arrow_back),
            Container(
              width: 116.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: const Color(0xFF0E2C2F),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.local_shipping,
                    color: Color(0xff25A1AB),
                    size: 20.sp,
                  ),
                  SizedBox(width: 6),
                  Text(
                    "FIELDTECH",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ),
            _iconBtn(Icons.more_vert),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return InkWell(
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Color(0xFF103033),
        ),
        child: InkWell(
          onTap: () {
            Get.back();
          },
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }

  // ================= JOB CHIP =================
  Widget _jobChip() {
    return Positioned(
      left: 16,
      top: 350,
      child: Obx(
        () => Container(
          height: 34.h,
          // width: 94.w,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF162628),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Color(0xff25A1AB)),
          ),
          child: Row(
            children: [
              const CircleAvatar(radius: 5, backgroundColor: Color(0xff25A1AB)),
              const SizedBox(width: 6),
              Text(
                controller.jobId.value,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= BOTTOM SHEET =================
  Widget _bottomSheet() {
    return DraggableScrollableSheet(
      initialChildSize: 0.56,
      minChildSize: 0.35,
      maxChildSize: 0.56,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Color(0xFF162628),
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          ),
          child: Column(
            children: [
              SizedBox(height: 10.h),

              // drag indicator
              Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 26),

              /// 👇 IMPORTANT PART
              Expanded(
                child: ListView(
                  controller: scrollController, // ⭐ MUST
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 20.h,
                          width: 20.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF25A1AB).withOpacity(0.3),
                          ),
                          child: Icon(
                            Icons.check_circle,
                            size: 12.sp,
                            color: const Color(0xFF25A1AB),
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          "ARRIVAL DETECTED",
                          style: TextStyle(
                            color: Color(0xff25A1AB),
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 14.h),

                    Obx(
                      () => Text(
                        controller.siteName.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Obx(
                      () => Row(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 4.h),
                            child: const Icon(
                              Icons.location_on,
                              color: Color(0xff25A1AB),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              controller.address.value,
                              style: TextStyle(
                                color: Color(0xff25A1AB),
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 18.h),

                    Row(
                      children: [
                        _actionButton(Icons.call, "Call Site"),
                        SizedBox(width: 18),
                        _actionButton(Icons.map, "Directions"),
                      ],
                    ),

                    SizedBox(height: 18.h),
                    _timeCard(),
                    const SizedBox(height: 30),
                    GradientButton(
                      text: "Check In Now",
                      onPressed: () {
                        // check-in logic
                      },
                      icon: Icons
                          .login_rounded, // ya Icons.login, Icons.check etc.
                      iconSize: 18.sp, // optional
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _actionButton(IconData icon, String title) {
    return Expanded(
      child: Container(
        height: 48.h,
        width: 165.w,
        decoration: BoxDecoration(
          color: const Color(0xFF204E52),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w400,
                fontSize: 15.sp,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timeCard() {
    return Obx(
      () => Container(
        width: 250.w,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF204E52),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "LOGGED TIME",
                  style: TextStyle(
                    color: Color(0xff25A1AB),
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  controller.loggedTime.value,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Container(
              height: 46.h,
              width: 46.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0x4D5DB3E2).withOpacity(
                  0.3,
                ), 
              ),
              child: Icon(
                Icons.access_time_filled_sharp,
                size: 24.sp,
                color: const Color(0xFF25A1AB),
              ),
            ),
            // const CircleAvatar(
            //   radius: 22,
            //   backgroundColor: Colors.teal,
            //   child: Icon(Icons.access_time, color: Colors.white),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _checkInButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.teal, Colors.green]),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Center(
        child: Text(
          "Check In Now",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
