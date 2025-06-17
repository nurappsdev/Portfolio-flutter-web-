import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';  // Import the package

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),  // Adjust padding using ScreenUtil
      child: Column(
        children: [
          Text(
            'My Projects',
            style: TextStyle(
              fontSize: 36.sp,  // Scale font size using ScreenUtil
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 40.h),  // Scale height of SizedBox
          Wrap(
            spacing: 30.w,  // Scale spacing between items
            runSpacing: 30.h,  // Scale runSpacing
            alignment: WrapAlignment.center,
            children: [
              _projectCard('Project One', 'assets/images/mockup1.png'),
              _projectCard('Project Two', 'assets/images/mockup1.png'),
              _projectCard('Project Three', 'assets/images/mockup1.png'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _projectCard(String title, String imagePath) {
    return Card(
      color: const Color(0xff112240),
      elevation: 5,
      child: SizedBox(
        width: 350.w,  // Scale width using ScreenUtil
        child: Column(
          children: [
            Image.asset(imagePath, height: 200.h, fit: BoxFit.cover),  // Scale image height
            Padding(
              padding: EdgeInsets.all(16.w),  // Scale padding
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 20.sp,  // Scale font size using ScreenUtil
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
