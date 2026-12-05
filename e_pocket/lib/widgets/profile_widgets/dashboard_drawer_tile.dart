import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class DashboardDrawerTile extends StatelessWidget {
  final int currentIndex;
  final int tileIndex;
  final IconData icon;
  final String title;
  final VoidCallback onTileTap;

  const DashboardDrawerTile({
    super.key,
    required this.currentIndex,
    required this.tileIndex,
    required this.icon,
    required this.title,
    required this.onTileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        padding: EdgeInsets.all(0),
        decoration: BoxDecoration(
          shape: BoxShape.rectangle,
          border: Border.all(
            color: currentIndex == tileIndex
                ? AppColors.border
                : AppColors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(40),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Icon(icon, size: 30),
          title: Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(fontSize: 18),
          ),

          selected: currentIndex == tileIndex,
          selectedTileColor: AppColors.soft,
          selectedColor: AppColors.ink,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),

          minTileHeight: 52,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          horizontalTitleGap: 18,

          onTap: onTileTap,
        ),
      ),
    );
  }
}
