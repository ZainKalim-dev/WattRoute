import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wattroute/modules/confirm_completion/controllers/confirm_completion_controller.dart';
import 'package:wattroute/modules/confirm_completion/views/confirm_completion_view.dart';

import '../../../widgets/common/site_info_card.dart';
import '../../../widgets/common/status_button.dart';
import '../../../widgets/common/gradient_button.dart';
import '../controllers/stop_notes_controller.dart';

class StopNotesView extends StatelessWidget {
  const StopNotesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StopNotesController>();

    return Scaffold(
      backgroundColor: const Color(0xFF162628),
      appBar: AppBar(
        backgroundColor: const Color(0xFF162628),
        elevation: 0,
        automaticallyImplyLeading: false, // removes default back button
        titleSpacing: 0,
        title: Padding(
          padding: EdgeInsets.only(left: 15.w),
          child: Row(
            children: [
              Container(
                height: 40.h,
                width: 40.w,
                decoration: BoxDecoration(
                  color: const Color(0xFF0E2C2F),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(
                  Icons.local_shipping,
                  color: const Color(0xff25A1AB),
                  size: 20.sp,
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                "FieldNotes",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 15.w),
            child: GestureDetector(
              onTap: () {
                // Add your cancel logic here (e.g. Get.back())
                Get.back();
              },
              child: Text(
                'CANCEL',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  color: const Color(0xff25A1AB),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Removed _topBar() — now using AppBar ↑

              SizedBox(height: 8.h), // small spacing after AppBar (adjust as needed)

              SiteInfoCard(
                imageUrl: 'assets/images/stopNotes.png',
                title: 'Acme Corp HQ',
                subtitle: 'Sector 7, Industrial Park',
                serviceCall: '#4092',
                callNumber: 'Service Call',
              ),

              SizedBox(height: 14.h),

              // MARK STATUS
              Text(
                'MARK STATUS',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14.sp,
                  fontFamily: 'Inter',
                ),
              ),
              SizedBox(height: 16.h),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatusButton(
                    IconBgcolor: const Color(0xff89DEE5),
                    // icon: Icons.warning,
                    svgPath:'assets/images/danger-triangle-solid.svg',
                    label: 'Issue Found',
                    color: const Color(0xFF25A1AB),
                    onTap: () => controller.setStatus('Issue Found'),
                  ),
                  StatusButton(
                    IconBgcolor: const Color(0xff204E52),
                    icon: Icons.history,
                    label: 'Follow Up',
                    color: const Color(0xFF193B3E),
                    onTap: () => controller.setStatus('Follow Up'),
                  ),
                  StatusButton(
                    IconBgcolor: const Color(0xff204E52),
                    icon: Icons.check_circle,
                    label: 'Completed',
                    color: const Color(0xFF193B3E),
                    onTap: () => controller.setStatus('Completed'),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              // SITE NOTES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'SITE NOTES',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14.sp,
                      fontFamily: 'Inter',
                    ),
                  ),
                  TextButton(
                    onPressed: controller.viewHistory,
                    child: Text(
                      'View History',
                      style: TextStyle(
                        color: const Color(0xFF25A1AB),
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              // TEXT FIELD
              SizedBox(
                height: 216.h,
                width: double.infinity,
                child: TextField(
                  expands: true,
                  maxLines: null,
                  minLines: null,
                  textAlignVertical: TextAlignVertical.top,
                  maxLength: controller.maxNotes,
                  style: TextStyle(color: Colors.white, fontSize: 15.sp),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xff193B3E),
                    counterText: '', // hide default 0/500
                    hintText:
                        'Type notes regarding the visit, equipment status, or customer requests...',
                    hintStyle: TextStyle(
                      color: Colors.white38,
                      fontSize: 14.sp,
                    ),
                    contentPadding: EdgeInsets.all(14.w),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: Colors.white24,
                        width: 1.2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: const BorderSide(
                        color: Color(0xFF25A1AB),
                        width: 1.6,
                      ),
                    ),
                  ),
                  onChanged: (value) => controller.notes.value = value,
                ),
              ),
              SizedBox(height: 30.h),

              // MIC + COUNTER ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Obx(
                    () => Text(
                      '${controller.notes.value.length}/${controller.maxNotes}',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                  Container(
                    height: 40.h,
                    width: 40.w,
                    decoration:  BoxDecoration(
                      color: Color(0xFF193B3E),
                      shape: BoxShape.circle,
                      border: Border.all(color:Color(0xff25A1AB) )
                    ),
                    child: Icon(
                      Icons.mic,
                      color: const Color(0xFF25A1AB),
                      size: 24.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),

              // SAVE BUTTON
              GradientButton(
                text: "Save",
                fontSize: 18.sp,
                // onPressed: controller.saveNotes,
                onPressed: () {
                  Get.put(ConfirmCompletionController());
                  Get.to(ConfirmCompletionView());
                },
                iconSize: 18.sp,
              ),

              SizedBox(height: 24.h), // optional bottom spacing
            ],
          ),
        ),
      ),
    );
  }
}