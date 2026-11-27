import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingNavigationIndicator extends StatelessWidget {
  const new({super.key, required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return AnimatedSmoothIndicator(
      activeIndex: activeIndex,
      count: 3,
      effect: ExpandingDotsEffect(
        dotHeight: 6,
        dotWidth: 6,
        spacing: 8,
        activeDotColor: AppColors.ink,
      ),
    );
  }
}
