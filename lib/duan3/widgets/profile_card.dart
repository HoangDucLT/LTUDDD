import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

class ProfileStat {
  const ProfileStat(this.value, this.label);

  final String value;
  final String label;
}

/// GD 3 · Thẻ hồ sơ cá nhân
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.job,
    required this.stats,
    required this.onFollow,
    required this.onMessage,
  });

  final String name;
  final String job;
  final List<ProfileStat> stats;
  final VoidCallback onFollow;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    final divider = Divider(height: 1, color: AppColors.dividerOf(context));
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      elevation: 2,
      color: AppColors.surfaceOf(context),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _CoverWithAvatar(),
          const SizedBox(height: AppSizes.s8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.s16),
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppSizes.fontTitle,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimaryOf(context),
              ),
            ),
          ),
          Text(job, style: TextStyle(color: AppColors.textSecondaryOf(context))),
          const SizedBox(height: AppSizes.s16),
          divider,
          _StatsRow(stats: stats),
          divider,
          _ActionButtons(onFollow: onFollow, onMessage: onMessage),
        ],
      ),
    );
  }
}

/// Ảnh bìa + ảnh đại diện đè lên ranh giới.
/// Chiều cao Stack = ảnh bìa + nửa dưới ảnh đại diện, nên không bị cắt và bấm được.
class _CoverWithAvatar extends StatelessWidget {
  const _CoverWithAvatar();

  static const double _coverHeight = 120;
  static const double _avatarRadius = 44;
  static const double _avatarBorder = 4;
  static const double _outerRadius = _avatarRadius + _avatarBorder;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _coverHeight + _outerRadius,
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: _coverHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.blue.shade300, Colors.blue.shade800],
                ),
              ),
            ),
          ),
          Positioned(
            top: _coverHeight - _outerRadius,
            left: 0,
            right: 0,
            child: Center(
              child: CircleAvatar(
                radius: _outerRadius,
                backgroundColor: AppColors.surfaceOf(context),
                child: const CircleAvatar(
                  radius: _avatarRadius,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.person, size: _avatarRadius, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats});

  final List<ProfileStat> stats;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.s12),
      child: Row(
        children: [
          for (final stat in stats)
            Expanded(
              child: Column(
                children: [
                  Text(
                    stat.value,
                    style: TextStyle(
                      fontSize: AppSizes.fontSubtitle,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimaryOf(context),
                    ),
                  ),
                  Text(
                    stat.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: AppSizes.fontCaption,
                      color: AppColors.textSecondaryOf(context),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.onFollow, required this.onMessage});

  final VoidCallback onFollow;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusSmall),
    );
    return Padding(
      padding: const EdgeInsets.all(AppSizes.s16),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: FilledButton(
              onPressed: onFollow,
              style: FilledButton.styleFrom(backgroundColor: AppColors.primary, shape: shape),
              child: const Text('Theo dõi'),
            ),
          ),
          const SizedBox(width: AppSizes.s12),
          Expanded(
            flex: 2,
            child: OutlinedButton(
              onPressed: onMessage,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: shape,
              ),
              child: const Text('Nhắn tin'),
            ),
          ),
        ],
      ),
    );
  }
}
