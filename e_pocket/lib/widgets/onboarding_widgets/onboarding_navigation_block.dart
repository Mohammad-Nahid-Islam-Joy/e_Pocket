import 'package:e_pocket/pages/onboarding/welcome_page.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_navigation_indicator.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingNavigationBlock extends StatelessWidget {
  final int activeIndex;
  final bool replaceRoute;
  final String nextPage;

  const OnBoardingNavigationBlock({
    super.key,
    required this.activeIndex,
    required this.replaceRoute,
    required this.nextPage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        OnBoardingNavigationIndicator(activeIndex: activeIndex),

        SizedBox(height: 32),

        ElevatedButton(
          onPressed: () {
            replaceRoute
                ? Navigator.pushNamedAndRemoveUntil(
                    context,
                    nextPage,
                    (route) => route.settings.name == WelcomePage.name,
                  )
                : Navigator.pushNamed(context, nextPage);
          },
          child: Text("Next"),
        ),
      ],
    );
  }
}
