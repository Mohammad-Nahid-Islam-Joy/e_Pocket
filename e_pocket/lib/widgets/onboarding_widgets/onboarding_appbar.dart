import 'package:e_pocket/pages/auth/add_user_page.dart';
import 'package:e_pocket/pages/onboarding/welcome_page.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showSkipButton;

  const OnBoardingAppBar({super.key, this.showSkipButton = true});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text("E-Pocket"),

          if (showSkipButton)
            TextButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AddUserPage.name,
                  (route) => route.settings.name == WelcomePage.name,
                );
              },
              child: Text("Skip", style: Theme.of(context).textTheme.bodySmall),
            ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
