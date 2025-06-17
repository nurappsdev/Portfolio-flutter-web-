import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';  // Import the package

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 50.h), // Use ScreenUtil for vertical padding
      color: const Color(0xff001e3c),
      child: Column(
        children: [
          Text(
            "Let's build something amazing together!",
            style: TextStyle(
              fontSize: 28.sp,  // Scale font size using ScreenUtil
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 30.h),  // Scale height using ScreenUtil
          ElevatedButton(
            onPressed: () => _launchURL('mailto:your.email@example.com'), // Your email here
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h), // Scale padding using ScreenUtil
            ),
            child: Text(
              'Contact Me',
              style: TextStyle(fontSize: 16.sp),  // Scale font size using ScreenUtil
            ),
          ),
          SizedBox(height: 40.h),  // Scale height using ScreenUtil
          const Divider(color: Colors.white24, indent: 100, endIndent: 100),
          SizedBox(height: 20.h),  // Scale height using ScreenUtil
          Text(
            'Copyright © 2024 Your Name. All Rights Reserved.',
            style: TextStyle(color: Colors.white70, fontSize: 14.sp),  // Scale font size using ScreenUtil
          ),
        ],
      ),
    );
  }

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      throw 'Could not launch $url';
    }
  }
}
