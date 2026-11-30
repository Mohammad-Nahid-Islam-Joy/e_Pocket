import 'package:material_ui/material_ui.dart';

class AppTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextEditingController textEditingController;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    required this.hintText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          labelText,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(fontWeight: .bold),
        ),

        SizedBox(height: 7),

        TextFormField(
          controller: textEditingController,

          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: Theme.of(context).textTheme.labelSmall
                ?.copyWith(fontSize: 14),
          ),

          validator: validator,
        ),
      ],
    );
  }
}
