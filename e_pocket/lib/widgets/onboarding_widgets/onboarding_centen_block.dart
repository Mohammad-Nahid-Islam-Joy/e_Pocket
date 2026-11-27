import 'package:material_ui/material_ui.dart';

class OnBoardingCentenBlock extends StatelessWidget {
  final String titleText;
  final String subtitleText;

  const OnBoardingCentenBlock({
    super.key,
    required this.titleText,
    required this.subtitleText,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .centerLeft,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(titleText, style: Theme.of(context).textTheme.headlineLarge),

          SizedBox(height: 18),

          Text(
            subtitleText,
            style: Theme.of(context).textTheme.bodySmall!
                .copyWith(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
