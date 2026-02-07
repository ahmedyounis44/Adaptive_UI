import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Homebutton extends StatelessWidget {
  final IconData? icon;
  final bool? showIcon;
  final String title;
  final Color color;
  final Color? bodercolor;
  final Color? iconcolor;
  const Homebutton({
    super.key,
    required this.title,
    required this.color,
     this.showIcon=false,
    this.bodercolor,
    this.icon,
    this.iconcolor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      width: 350,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
            side: BorderSide(color: bodercolor ?? color, width: 2.w),
          ),
        ),
        onPressed: () {},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: color== Color(0xFFF5F6FA)? const Color(0xFF2E2F5B) : const Color(0xFFF5F6FA)),
            ),
            SizedBox(width: 10),
              if (showIcon == true )
                Icon(icon, color: iconcolor),
              //const Icon(Icons.camera_alt_outlined, color: Color(0xFFF5F6FA)),
            //const Icon(Icons.camera_alt_outlined, color: Color(0xFFF5F6FA)),
          ],
        ),
      ),
    );
  }
}
