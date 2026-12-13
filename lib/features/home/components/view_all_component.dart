import 'package:flutter/material.dart';
import 'package:newelgandy/core/constants/app_sizes.dart';

class ViewAllComponent extends StatelessWidget {
  ViewAllComponent({
    super.key,
    required this.title,
    this.colorTitle,
    required this.onTap,
  });
  String title;
  Color? colorTitle;
  Function() onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.ph16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: AppSizes.sp16,
              fontWeight: FontWeight.w700,
              color: colorTitle ?? Color(0xffFFFCFC),
            ),
          ),
          InkWell(
            onTap: onTap,
            child: Text(
              'View All',
              style: TextStyle(
                fontSize: AppSizes.sp14,
                fontWeight: FontWeight.w400,
                color: colorTitle ?? Color(0xffFFFCFC),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
