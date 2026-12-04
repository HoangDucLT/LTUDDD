import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Icon tròn nền nhạt, dùng ở đầu mỗi dòng menu / cài đặt.
class CircleIcon extends StatelessWidget {
  const CircleIcon(this.icon, {super.key, this.color = AppColors.primary});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: AppColors.softBlueBgOf(context),
      child: Icon(icon, size: 20, color: color),
    );
  }
}
