import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../utils/format.dart';

/// Hàng đánh giá: 5 sao, điểm số và số lượt đánh giá.
class RatingRow extends StatelessWidget {
  const RatingRow({
    super.key,
    required this.rating,
    required this.reviewCount,
    this.starSize = 12,
    this.fontSize = AppSizes.fontCaption,
  });

  final double rating;
  final int reviewCount;
  final double starSize;
  final double fontSize;

  IconData _iconFor(int index) {
    if (rating >= index + 1) return Icons.star;
    if (rating >= index + 0.5) return Icons.star_half;
    return Icons.star_border;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++) Icon(_iconFor(i), size: starSize, color: AppColors.star),
        const SizedBox(width: AppSizes.s4),
        Text(
          rating.toStringAsFixed(1),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimaryOf(context),
          ),
        ),
        if (reviewCount > 0) ...[
          const SizedBox(width: 2),
          Flexible(
            child: Text(
              '(${formatCount(reviewCount)})',
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: fontSize,
                color: AppColors.textSecondaryOf(context),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
