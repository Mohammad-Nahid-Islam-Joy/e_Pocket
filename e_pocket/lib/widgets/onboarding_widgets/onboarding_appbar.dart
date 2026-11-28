import 'package:e_pocket/pages/onboarding/initial_wallet_setup.dart';
import 'package:e_pocket/pages/onboarding/welcome_page.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingAppBar extends StatelessWidget implements PreferredSizeWidget {
  const OnBoardingAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          Text("E-Pocket"),
          TextButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                InitialWalletSetup.name,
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
