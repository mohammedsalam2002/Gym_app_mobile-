import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:uifigma_util/screens/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), 
      // 375x812 هي مقاسات شاشة iPhone X كمقياس أساسي للتصميم
      minTextAdapt: true,   // يضمن أن النصوص ما تنضغط أو تنقص في شاشات صغيرة جدًا.
      splitScreenMode: true,  // يدعم وضع الشاشة المنقسمة (على التابلت أو الشاشات الكبيرة).
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ScreenUtil Example',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: child,
        );
      },
      child: const HomePage(),
    );
  }
}





