import 'package:e_pocket/pages/onboarding/onboarding_page_three.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_centen_block.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_navigation_block.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageTwo extends StatelessWidget {
  static const name = "/onboradin-page-two";
  const OnboardingPageTwo({super.key});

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

                Image.asset(
                  'assets/Images/onBoarding02.png',
                  width: 345,
                  height: 360,
                ),

                OnBoardingCentenBlock(
                  titleText: "Your Money,\nOrganized",
                  subtitleText: "Separate your money into different wallets and\nmanage your funds effortlessly.",
                ),

                OnBoardingNavigationBlock(
                  activeIndex: 1,
                  replaceRoute: false,
                  nextPage: OnboardingPageThree.name,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
