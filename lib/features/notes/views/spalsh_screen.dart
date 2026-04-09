import 'dart:async';
import 'package:ailiotte/core/routes/app_routes.dart';
import 'package:ailiotte/core/services/connectivity_service.dart';
import 'package:ailiotte/core/services/sync_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  void _initializeApp() {
    /// Start connectivity listener
    ConnectivityService().startListening();

    /// Process any pending queue (runs in background)
    SyncService().processQueue();

    /// Navigate after splash delay
    Timer(const Duration(seconds: 3), () {
      Get.offAllNamed(AppRoutes.notesScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF7F2),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon box
            Container(
              width: 90.w,
              height: 90.w,
              decoration: BoxDecoration(
                color: const Color(0xFF3D2C1E),
                borderRadius: BorderRadius.circular(24.r),
              ),
              child: Icon(
                Icons.note_alt_rounded,
                size: 44.sp,
                color: const Color(0xFFFAF7F2),
              ),
            ),

            SizedBox(height: 28.h),

            // App name
            Text(
              "Offline Notes",
              style: TextStyle(
                fontSize: 26.sp,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3D2C1E),
                letterSpacing: -0.4,
              ),
            ),

            SizedBox(height: 8.h),

            // Tagline
            Text(
              "Write anywhere. Sync anytime.",
              style: TextStyle(
                fontSize: 14.sp,
                color: const Color(0xFF8B6A50),
                fontWeight: FontWeight.w400,
              ),
            ),

            SizedBox(height: 56.h),

            // Loading indicator
            SizedBox(
              width: 22.w,
              height: 22.w,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: const Color(0xFF3D2C1E),
                backgroundColor: const Color(0xFFE8E0D5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
