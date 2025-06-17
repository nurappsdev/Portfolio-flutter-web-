import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import the ScreenUtil package

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w), // Use ScreenUtil for padding
      child: Column(
        children: [
          Text(
            'Personal Portfolio',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 50.sp, // Scale font size using ScreenUtil
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10.h), // Scale height using ScreenUtil
          Text(
            'Mobile App Developer',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 50.sp,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          SizedBox(height: 40.h), // Scale height using ScreenUtil
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('View My Work'),
              ),
              SizedBox(width: 20.w), // Scale width using ScreenUtil
              OutlinedButton(
                onPressed: () => _launchURL(
                    'https://drive.google.com/file/d/1YvqOIa0J44RHh-oQ3Fvt--uhQTEDFyqE/view?usp=sharing'),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Theme.of(context).primaryColor),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 20.h), // Scale padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r), // Scale radius
                  ),
                ),
                child: const Text('Download CV'),
              ),
            ],
          ),
          SizedBox(height: 60.h), // Scale height using ScreenUtil
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMockup('assets/images/mockup1.png'),
              // _buildMockup('assets/images/mockup2.png'),
              // _buildMockup('assets/images/mockup3.png'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMockup(String imagePath) {
    return SizedBox(
      height: 400.h, // Scale height using ScreenUtil
      child: Image.asset(imagePath),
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
