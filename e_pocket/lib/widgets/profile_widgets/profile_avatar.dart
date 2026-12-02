import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileAvatar extends StatelessWidget {
  final double avatarSize;
  final IconData avatarIcon;
  const ProfileAvatar({
    super.key,
    required this.avatarSize,
    required this.avatarIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(0),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border, width: 2),
      ),
      child: CircleAvatar(
        backgroundColor: AppColors.soft,
        radius: avatarSize,
        child: Icon(avatarIcon, size: avatarSize, color: AppColors.ink),
      ),
    );
  }
}
