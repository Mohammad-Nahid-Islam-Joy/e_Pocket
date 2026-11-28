import 'package:e_pocket/pages/onboarding/onboarding_page_two.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_centen_block.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_navigation_block.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageOne extends StatelessWidget {
  static const name = "/onboradin-page-one";
  const OnboardingPageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnBoardingAppBar(),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(28, 0, 28, 83),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                SizedBox(),

                Image.asset('assets/Images/onBoarding01.png', width: 345),

                OnBoardingCentenBlock(
                  titleText: "Know Where Your\nMoney Goes",
                  subtitleText: "Keep track of every transaction and understand\nyour spending habits.",
                ),

                OnBoardingNavigationBlock(
                  activeIndex: 0,
                  replaceRoute: false,
                  nextPage: OnboardingPageTwo.name,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
