import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  // Cairo , Tajawal ,Poppins , Inter 
  static TextTheme get lightTextTheme {
    return TextTheme(
      displayLarge: GoogleFonts.cairo(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
      headlineMedium: GoogleFonts.cairo(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      titleLarge: GoogleFonts.cairo(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black,
      ),
      bodyLarge: GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Colors.black87,
      ),
      bodyMedium: GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: Colors.grey[700],
      ),
    );
  }
}



// import 'package:flutter/material.dart';
// import 'package:movie_app/core/global/theme/app_color/app_color_light.dart';

// class AppTextTheme {
//   // 1. ثيم الخطوط للوضع النهاري
//   static TextTheme get lightTextTheme => _buildTextTheme(
//         primaryColor: AppColorLight.lightTextPrimary,
//         secondaryColor: AppColorLight.lightTextSecondary,
//       );

//   // 2. ثيم الخطوط للوضع الليلي
//   static TextTheme get darkTextTheme => _buildTextTheme(
//         primaryColor: AppColors.darkTextPrimary,
//         secondaryColor: AppColors.darkTextSecondary,
//       );

//   // 3. دالة موحدة لمنع تكرار الكود (DRY Principle)
//   static TextTheme _buildTextTheme({
//     required Color primaryColor,
//     required Color secondaryColor,
//   }) {
//     return TextTheme(
//       displayLarge: TextStyle(
//         fontFamily: 'Cairo', // أو GoogleFonts.cairo().fontFamily
//         fontSize: 32.sp,     // .sp بتخلي الخط Responsive
//         fontWeight: FontWeight.bold,
//         color: primaryColor,
//       ),
//       headlineMedium: TextStyle(
//         fontFamily: 'Cairo',
//         fontSize: 24.sp,
//         fontWeight: FontWeight.w600,
//         color: primaryColor,
//       ),
//       titleLarge: TextStyle(
//         fontFamily: 'Cairo',
//         fontSize: 20.sp,
//         fontWeight: FontWeight.w600,
//         color: primaryColor,
//       ),
//       bodyLarge: TextStyle(
//         fontFamily: 'Cairo',
//         fontSize: 16.sp,
//         fontWeight: FontWeight.normal,
//         color: primaryColor,
//       ),
//       bodyMedium: TextStyle(
//         fontFamily: 'Cairo',
//         fontSize: 14.sp,
//         fontWeight: FontWeight.normal,
//         color: secondaryColor,
//       ),
//     );
//   }
// }

