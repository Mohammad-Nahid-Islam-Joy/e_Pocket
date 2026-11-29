import 'package:e_pocket/pages/auth/add_user_page.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_appbar.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_centen_block.dart';
import 'package:e_pocket/widgets/onboarding_widgets/onboarding_navigation_block.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPageThree extends StatelessWidget {
  static const name = "/onboradin-page-three";
  const OnboardingPageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: OnBoardingAppBar(showSkipButton: false),

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsetsGeometry.fromLTRB(28, 0, 28, 83),
            child: Column(
              mainAxisAlignment: .spaceBetween,
              children: [
                SizedBox(),

                Image.asset(
                  'assets/Images/onBoarding03.png',
                  width: 345,
                  height: 333,
                ),

                OnBoardingCentenBlock(
                  titleText: "Take Control of\nYour Finances",
                  subtitleText: "Monitor your income, expenses, and balance in one convenient place.",
                ),

                OnBoardingNavigationBlock(
                  activeIndex: 2,
                  replaceRoute: true,
                  nextPage: AddUserPage.name,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
