import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Nút tròn nhỏ có nền (dùng cho nút quay lại, yêu thích nổi trên ảnh).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = AppSizes.iconButton,
    this.iconColor,
    this.backgroundColor,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? iconColor;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? AppColors.iconButtonBgOf(context),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            icon,
            size: size * 0.55,
            color: iconColor ?? AppColors.textPrimaryOf(context),
          ),
        ),
      ),
    );
  }
}
