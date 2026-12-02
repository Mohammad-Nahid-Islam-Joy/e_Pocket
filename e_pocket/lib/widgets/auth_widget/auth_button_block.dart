import 'package:material_ui/material_ui.dart';

class AuthButtonBlock extends StatelessWidget {
  final Text continueBtnText;
  final Text skipBtnText;
  final VoidCallback onPressedContinue;
  final VoidCallback onPressedSkip;
  final String tipText;

  const AuthButtonBlock({
    super.key,
    required this.continueBtnText,
    required this.onPressedContinue,
    required this.skipBtnText,
    required this.onPressedSkip,
    required this.tipText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(onPressed: onPressedContinue, child: continueBtnText),

        const SizedBox(height: 12),

        OutlinedButton(onPressed: onPressedSkip, child: skipBtnText),

        const SizedBox(height: 16),

        Text(
          tipText,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 10),
        ),
      ],
    );
  }
}
