import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';  // Import the package

import 'package:untitled1/widgets/footer.dart';
import 'package:untitled1/widgets/header.dart';
import 'package:untitled1/widgets/hero_section.dart';
import 'package:untitled1/widgets/projects_section.dart';
import 'package:untitled1/widgets/skills_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            constraints: BoxConstraints(maxWidth: 1200.w),  // Scale maxWidth with ScreenUtil
            child: Column(
              children: [
                Header(),
                SizedBox(height: 50.h),  // Scale height using ScreenUtil
                HeroSection(),
                SizedBox(height: 100.h),  // Scale height using ScreenUtil
                ProjectsSection(),
                SizedBox(height: 100.h),  // Scale height using ScreenUtil
                SkillsSection(),
                SizedBox(height: 100.h),  // Scale height using ScreenUtil
                Footer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
