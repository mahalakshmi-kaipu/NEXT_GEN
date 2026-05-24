import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:next_gen/app/modules/common/bindings/common_binding.dart';
import 'package:next_gen/app/modules/common/constants/colors.dart';
import 'app/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: CommonBinding(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: GoogleFonts.inter().fontFamily,
        highlightColor: white,
        colorScheme: ColorScheme.fromSeed(seedColor: white).copyWith(primary: white),
        scaffoldBackgroundColor: white,
        textTheme: GoogleFonts.interTextTheme(),
      ),
    ),
  );
}
