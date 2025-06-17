import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import the package

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h), // Use ScreenUtil for responsive padding
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Nur Islam Rajib', // Your name here
            style: TextStyle(
              fontSize: 24.sp, // Use ScreenUtil to scale font size
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              _navButton('Projects'),
              SizedBox(width: 20.w), // Scale width using ScreenUtil
              _navButton('Skills'),
              SizedBox(width: 20.w), // Scale width using ScreenUtil
              _navButton('Contact'),
              SizedBox(width: 30.w), // Scale width using ScreenUtil
              ElevatedButton(
                onPressed: () => _launchURL('mailto:info.nurislamrajib@gmail.com'), // Your email here
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h), // Scale padding
                ),
                child: Text(
                  'Hire Me',
                  style: TextStyle(fontSize: 16.sp), // Use ScreenUtil for responsive text size
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _navButton(String text) {
    return TextButton(
      onPressed: () {},
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16.sp, // Scale font size using ScreenUtil
        ),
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
