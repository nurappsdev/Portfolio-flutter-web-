import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'home_page.dart';
import 'package:flutter/foundation.dart';  

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Your Name - Portfolio',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         brightness: Brightness.dark,
//         primaryColor: const Color(0xff00a78e),
//         scaffoldBackgroundColor: const Color(0xff0a192f),
//         textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme)
//             .apply(bodyColor: Colors.white),
//         elevatedButtonTheme: ElevatedButtonThemeData(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color(0xff00a78e),
//             foregroundColor: Colors.white,
//             padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(30),
//             ),
//           ),
//         ),
//       ),
//       home: const HomePage(),
//     );
//   }
// }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _getDesignSize(),  // Set the base design screen size
      builder: (_, child) {
        return MaterialApp(
          title: 'Your Name - Portfolio',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: const Color(0xff00a78e),
            scaffoldBackgroundColor: const Color(0xff0a192f),
            textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme)
                .apply(bodyColor: Colors.white),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff00a78e),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: 30.w,  // Use ScreenUtil to adjust padding
                  vertical: 20.h,  // Use ScreenUtil to adjust padding
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.r),  // Use ScreenUtil for border radius
                ),
              ),
            ),
          ),
          home: const HomePage(),
        );
      },
    );
  }
    Size _getDesignSize() {
    if (kIsWeb) {
      return const Size(1440, 1024);  // Web design size (larger size for web)
    } else {
      return const Size(375, 812);  // Mobile design size (standard mobile size)
    }
  }
}
