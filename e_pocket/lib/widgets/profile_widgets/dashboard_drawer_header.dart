import 'package:e_pocket/widgets/profile_widgets/avatar_widget.dart';
import 'package:material_ui/material_ui.dart';

class DashboardDrawerHeader extends StatelessWidget {
  final String userName;
  final String userEmail;

  const DashboardDrawerHeader({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  @override
  Widget build(BuildContext context) {
    return DrawerHeader(
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,

        child: Column(
          crossAxisAlignment: .start,

          children: [
            AvatarWidget(avatarSize: 32, avatarIcon: Icons.person_outline),

            const SizedBox(height: 12),

            Text(
              userName,
              style: Theme.of(context).textTheme.headlineMedium
                  ?.copyWith(fontSize: 22),
            ),

            const SizedBox(height: 10),

            Text(
              userEmail,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
