import 'package:flutter/material.dart';
import 'constants/app_constants.dart';
import 'user_database.dart';
import 'utils/snackbars.dart';
import 'widgets/profile_card.dart';

/// GD 3 · Màn hình hiển thị thẻ hồ sơ cá nhân.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundOf(context),
      appBar: AppBar(
        title: Text(
          'Hồ sơ cá nhân',
          style: TextStyle(
            color: AppColors.textPrimaryOf(context),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: AppColors.surfaceOf(context),
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.s16),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: ProfileCard(
              name: UserDatabase.currentUserName,
              job: UserDatabase.isAdmin ? 'Quản trị cửa hàng' : 'Khách hàng thân thiết',
              stats: const [
                ProfileStat('24', 'Bài viết'),
                ProfileStat('1,2k', 'Người theo dõi'),
                ProfileStat('180', 'Đang theo dõi'),
              ],
              onFollow: () => showAppSnackBar(context, 'Đã theo dõi'),
              onMessage: () => showAppSnackBar(context, 'Chức năng nhắn tin sẽ được bổ sung sau'),
            ),
          ),
        ),
      ),
    );
  }
}
