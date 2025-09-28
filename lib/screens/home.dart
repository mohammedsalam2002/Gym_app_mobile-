import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:uifigma_util/core/custom_text.dart';
import 'package:uifigma_util/screens/addplan.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 3;
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(30.h),
            // for Search
            buildSreachContainer(),
            Gap(20.h),
            CustomText(
              text: 'Hello,',
              fontSize: 28.sp,
              fontWeight: FontWeight.w600,
            ),
            CustomText(
              text: 'Kathryn',
              fontSize: 28.sp,
              fontWeight: FontWeight.w300,
            ),
            Gap(20.h),
            // for Container&Carton Image
            buildStack(),
            Gap(20.h),
            CustomText(
              text: 'Daily Review',
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
            ),
            Gap(10.h),
            //build List of Daily Review
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  height: 300,
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (BuildContext context, index) {
                      return buildDailyReivewContainer();
                    },
                  ),
                ),

                Positioned(
                  bottom: -15,
                  right: 0,
                  left: 0,
                  child: Container(
                    width: double.infinity,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.center,
                        colors: [
                          const Color.fromARGB(211, 255, 255, 255),
                          const Color.fromARGB(255, 255, 255, 255),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Gap(50),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            buildNavItem(Icons.dashboard, 1),
                            buildNavItem(Icons.event, 2),
                            buildNavItem(Icons.add, 3, isCenter: true),
                            buildNavItem(Icons.chat_bubble_outline, 4),
                            buildNavItem(Icons.person, 5),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNavItem(IconData icon, int index, {bool isCenter = false}) {
    bool isSelected = index == selectedIndex;
    print('-------------------------------------$index');
    print('-------------------------------------$selectedIndex');

    if (isCenter) {
      return GestureDetector(
        onTap: () => onItemTapped(index),
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.green,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withAlpha(100),
                blurRadius: 15,
                spreadRadius: 5,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, size: 25, color: Colors.white),
        ),
      );
    } else {
      return GestureDetector(
        onTap: () => onItemTapped(index),
        child: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.green.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 28,
            color: isSelected ? Colors.green : Colors.grey,
          ),
        ),
      );
    }
  }

  Widget buildSreachContainer() {
    return Container(
      width: 319.w,
      height: 48.h,
      decoration: BoxDecoration(
        color: Color(0xFFF8F8F6),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Row(
        children: <Widget>[
          Gap(15.w),
          SvgPicture.asset('assest/svg/search-line.svg'),
          Gap(15.w),
          CustomText(
            text: 'Search',
            fontWeight: FontWeight.w500,
            color: Color(0xFF9B9B9B),
          ),
        ],
      ),
    );
  }

  // for Container&Carton Image
  Widget buildStack() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Color(0xFFF3F6C8),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: 'Your paln\nfor today',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                ),
                CustomText(
                  text: '1 of 4 completed',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                ),
                Gap(60.h),
                CustomText(
                  text: 'Show More',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  color: Color(0xFFEC7669),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 120,
          bottom: 40,
          child: Image.asset('assest/png/carton.png'),
        ),
      ],
    );
  }

  //build Daily Review
  Widget buildDailyReivewContainer() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 72,
          decoration: BoxDecoration(
            color: Color(0xFFF8F8F6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (c) => AddPaln()),
              );
            },
            title: CustomText(
              text: 'Oxycodone',
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
            ),
            subtitle: CustomText(
              text: '10:00 AM  Completed',
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: Color(0xFF9B9B9B),
            ),
            leading: SvgPicture.asset('assest/svg/cabsol.svg'),
            trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16),
          ),
        ),
        Gap(5),
      ],
    );
  }
}
