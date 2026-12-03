import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class AppTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextEditingController textEditingController;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? prefixText;

  const AppTextField({
    super.key,
    required this.textEditingController,
    required this.labelText,
    required this.hintText,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.prefixText,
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
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,

          decoration: InputDecoration(
            prefixText: prefixText,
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
