import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class DashboardAppBarButton extends StatelessWidget {
  final IconData btnIcon;
  final VoidCallback btnAction;

  const DashboardAppBarButton({
    super.key,
    required this.btnIcon,
    required this.btnAction,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: btnAction,
      icon: Icon(btnIcon, size: 30),

      color: AppColors.ink,
      style: IconButton.styleFrom(
        backgroundColor: AppColors.white,
        fixedSize: const Size(48, 48),

        shape: const CircleBorder(
          side: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
    );
  }
}
