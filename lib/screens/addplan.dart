import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:uifigma_util/core/custom_text.dart';

class AddPaln extends StatefulWidget {
  const AddPaln({super.key});

  @override
  State<AddPaln> createState() => _AddPalnState();
}

class _AddPalnState extends State<AddPaln> {
  int selectedIndex = 1;
  void onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  String dropdownValue1 = 'Pills';
  String dropdownValue2 = 'hour';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFFFFF),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(40),
            buildButtonBack(),
            Gap(40.h),
            CustomText(
              text: 'Add Plan',
              fontSize: 28.sp,
              fontWeight: FontWeight.w600,
            ),
            Gap(30.h),
            CustomText(
              text: 'Pills name',
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
            ),
            buildPillsNameContainer(),
            Gap(30.h),
            CustomText(
              text: 'Amount & How long?',
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
            ),
            Gap(10.h),
            Row(
              children: [
                buildListPillsContainer(
                  value: dropdownValue1,
                  items: ['Pills', 'Syrup', 'Tablet'],
                  icon: SvgPicture.asset('assest/svg/cabsol2.svg'),
                  onChanged: (newValue) {
                    setState(() {
                      dropdownValue1 = newValue!;
                    });
                  },
                ),
                Spacer(),
                buildListPillsContainer(
                  value: dropdownValue2,
                  items: ['hour', 'days', 'month'],
                  icon: SvgPicture.asset('assest/svg/calender.svg'),
                  onChanged: (newValue) {
                    setState(() {
                      dropdownValue2 = newValue!;
                    });
                  },
                ),
              ],
            ),
            Gap(30.h),
            CustomText(
              text: 'Food & Pills',
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
            ),
            Gap(10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                buildFoodContainer(
                  'assest/svg/point.svg',
                  'assest/svg/shwka.svg',
                  'assest/svg/circaler.svg',
                  1,
                ),
                buildFoodContainer(
                  'assest/svg/shwka.svg',
                  'assest/svg/point.svg',
                  'assest/svg/circaler.svg',
                  2,
                ),
                buildFoodContainer(
                  'assest/svg/shwka.svg',
                  'assest/svg/circaler.svg',
                  'assest/svg/point.svg',
                  3,
                ),
              ],
            ),
            Gap(30.h),
            CustomText(
              text: 'Notification',
              fontSize: 17.sp,
              fontWeight: FontWeight.w600,
            ),
            Gap(10.h),
            //notifiction
            buildAddNotification(),
            Spacer(),
            buildButtonDone(),
          ],
        ),
      ),
    );
  }

  Widget buildButtonBack() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xFFF8F8F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.arrow_back_rounded,
          color: Colors.grey.shade600,
          size: 22,
        ),
      ),
    );
  }

  Widget buildPillsNameContainer() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.only(bottom: 10),
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        color: Color(0xFFF8F8F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: CustomText(
          text: 'Oxycodone',
          fontSize: 15.sp,
          fontWeight: FontWeight.w500,
        ),
        leading: SvgPicture.asset('assest/svg/cabsol.svg'),
        trailing: Icon(Icons.qr_code_scanner, size: 20, color: Colors.green),
      ),
    );
  }

  Widget buildListPillsContainer({
    required String value,
    required List<String> items,
    required Widget icon,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: 150,
      height: 55,
      decoration: BoxDecoration(
        color: Color(0xFFF8F8F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 10),
          const Text(
            '2',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          DropdownButton<String>(
            value: value,
            underline: const SizedBox(),
            elevation: 1,
            icon: const Icon(Icons.arrow_drop_down),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget buildFoodContainer(String svg1, String svg2, String svg3, int index) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onItemTapped(index),
      child: Container(
        width: 96,
        height: 90,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF1BD15D) : Color(0xFFF8F8F6),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              svg1,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            Gap(4),
            SvgPicture.asset(
              svg2,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            Gap(4),
            SvgPicture.asset(
              svg3,
              color: isSelected ? Colors.white : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAddNotification() {
    return Row(
      children: [
        Container(
          width: 255.w,
          height: 48.h,
          decoration: BoxDecoration(
            color: Color(0xFFF8F8F6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(20),
              SvgPicture.asset('assest/svg/jars.svg'),
              Gap(10),
              CustomText(
                text: '10:00 AM',
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
        Spacer(),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: const Color.fromARGB(146, 200, 230, 201),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(Icons.add, color: Colors.green, size: 22),
        ),
      ],
    );
  }

  Widget buildButtonDone() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: Color(0xFF1BD15D),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: CustomText(
            text: 'Done',
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }


}
