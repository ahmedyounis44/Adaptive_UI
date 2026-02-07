import 'package:flutter/material.dart';
import 'package:flutter_adaptiveui/widgets/homebutton.dart';
import 'package:flutter_adaptiveui/widgets/homecard.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;
    print('Screen Width: $screenWidth, Screen Height: $screenHeight');
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E2F5B),
        title: Padding(
          padding: EdgeInsets.only(left: 30.w),
          child: const Text(
            'SignSight',
            style: TextStyle(color: Color(0xFFF5F6FA)),
          ),
        ),
        centerTitle: false,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10.h),

            /// Title
            Text(
              'SignSight',
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2E2F5B),
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              'Breaking communication barriers\nwith real-time sign language\ntranslation',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.sp, color: Colors.black),
            ),

            SizedBox(height: 20.h),

            Homebutton(
              title: 'Start Translating',
              bodercolor: const Color(0xFF2E2F5B),
              color: const Color(0xFF2E2F5B),
              icon: Icons.camera_alt_outlined,
              iconcolor: const Color(0xFFF5F6FA),
              showIcon: true,
            ),

            /// Start button
            SizedBox(height: 25.h),
            if (screenWidth > 850)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Homecard(
                    icon: Icons.camera_alt_outlined,
                    title: 'Capture Signs',
                    desc:
                        'Use your camera to capture sign language in real-time.',
                  ),
                  SizedBox(width: 8.h),

                  Homecard(
                    icon: Icons.menu,
                    title: 'Text Translation',
                    desc: 'Convert signs to readable text instantly.',
                  ),
                  SizedBox(width: 8.h),

                  Homecard(
                    icon: Icons.volume_up_outlined,
                    title: 'Voice Output',
                    desc:
                        'Listen to spoken translations for better communication.',
                  ),
                ],
              )
            else
              Column(
                children: [
                  Homecard(
                    icon: Icons.camera_alt_outlined,
                    title: 'Capture Signs',
                    desc:
                        'Use your camera to capture sign language in real-time.',
                  ),
                  SizedBox(height: 16.h),

                  Homecard(
                    icon: Icons.menu,
                    title: 'Text Translation',
                    desc: 'Convert signs to readable text instantly.',
                  ),
                  SizedBox(height: 16.h),

                  Homecard(
                    icon: Icons.volume_up_outlined,
                    title: 'Voice Output',
                    desc:
                        'Listen to spoken translations for better communication.',
                  ),
                ],
              ),

            SizedBox(height: 20.h),

            /// How it works
            Container(
              width: 300.w,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6.r)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How It Works',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF2E2F5B),
                    ),
                  ),
                  SizedBox(height: 12),
                  _step('1. Point your camera at sign language gestures.'),
                  _step('2. Press and hold the record button.'),
                  _step('3. View the translation as text or listen.'),
                  _step('4. All translations are saved in History.'),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            if (screenWidth > 850)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Homebutton(
                    title: 'Start Translating',
                    bodercolor: const Color(0xFF2E2F5B),
                    color: const Color(0xFF2E2F5B),
                    icon: Icons.camera_alt_outlined,
                    iconcolor: const Color(0xFFF5F6FA),
                    showIcon: true,
                  ),

                  SizedBox(width: 10.w),
                  Homebutton(
                    title: 'View History',
                    bodercolor: const Color(0xFF2E2F5B),
                    color: const Color(0xFFF5F6FA),
                    icon: Icons.history,
                    iconcolor: const Color(0xFF2E2F5B),
                    showIcon: true,
                  ),
                ],
              )
            else
              Column(
                children: [
                  Homebutton(
                    title: 'Start Translating',
                    bodercolor: const Color(0xFF2E2F5B),
                    color: const Color(0xFF2E2F5B),
                  ),
                  SizedBox(height: 20.h),
                  Homebutton(
                    title: 'View History',
                    bodercolor: const Color(0xFF2E2F5B),
                    color: const Color(0xFFF5F6FA),
                    icon: Icons.history,
                    iconcolor: const Color(0xFF2E2F5B),
                    showIcon: true,
                  ),
                ],
              ),
          ],
        ),
      ),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _step(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: Colors.black),
      ),
    );
  }

  Widget _bottomBar() {
    return BottomNavigationBar(
      selectedItemColor: const Color(0xFF2E2F5B),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
        BottomNavigationBarItem(
          icon: Icon(Icons.camera_alt_outlined),
          label: 'Translate',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
      ],
    );
  }
}
