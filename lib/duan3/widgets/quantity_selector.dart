import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Bộ chọn số lượng - / số / +. Gọi [onChanged] với giá trị mới (có thể là 0).
class QuantitySelector extends StatelessWidget {
  const QuantitySelector({super.key, required this.quantity, required this.onChanged});

  final int quantity;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderOf(context)),
        borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(icon: Icons.remove, onTap: () => onChanged(quantity - 1)),
          SizedBox(
            width: 32,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: AppSizes.fontBody,
                color: AppColors.textPrimaryOf(context),
              ),
            ),
          ),
          _StepButton(
            icon: Icons.add,
            onTap: quantity >= AppConfig.maxQuantity ? null : () => onChanged(quantity + 1),
          ),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
      child: SizedBox(
        width: 32,
        height: 32,
        child: Icon(
          icon,
          size: 18,
          color: onTap == null
              ? AppColors.textSecondaryOf(context)
              : AppColors.textPrimaryOf(context),
        ),
      ),
    );
  }
}
