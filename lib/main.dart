import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const MentalCheckApp());
}

class MentalCheckApp extends StatelessWidget {
  // constructor พร้อมส่ง key ไปยังคลาสแม่ (super.key) สำหรับให้ Flutter ระบุ Widget
  const MentalCheckApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ชื่อแอป MentalCheck
      title: 'MentalCheck',

      // ปิดแถบ banner "DEBUG" ที่มุมขวาบนตอนรันโหมด debug
      debugShowCheckedModeBanner: false,

      // กำหนดธีม (รูปลักษณ์โดยรวม) ของแอป
      theme: ThemeData(
        textTheme: GoogleFonts.notoSansThaiTextTheme(),

        // ตั้งสีพื้นหลังของ Scaffold ทุกหน้าให้เป็นสีดำเข้ม (#1A1A1A)
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
      ),

      // กำหนดหน้าจอแรกที่จะแสดงเมื่อเปิดแอป คือ QuestionScreen
      home: const HomeScreen(),
    );
  }
}