import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ToggleIableIconButton extends StatelessWidget {
  final bool isWalletIconSelected;
  final VoidCallback toggleAction;
  final IconData icon;

  const ToggleIableIconButton({
    super.key,
    required this.isWalletIconSelected,
    required this.toggleAction,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: isWalletIconSelected ? AppColors.ink : AppColors.white,
        foregroundColor: isWalletIconSelected ? AppColors.white : AppColors.ink,
        fixedSize: const Size(60, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isWalletIconSelected ? AppColors.white : AppColors.border,
            width: 1,
          ),
        ),
      ),
      onPressed: toggleAction,
      icon: Icon(icon, size: 30),
    );
  }
}
