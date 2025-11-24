import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:spotify_clone/config/themes/themes.dart';

class CustomInput extends StatelessWidget {
  const CustomInput({
    super.key,
    required TextEditingController controller,
    required String title,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    Iterable<String>? autofillHints,
    TextInputType? keyboardType,
    String? note,
  }) : _inputFormatters = inputFormatters,
       _controller = controller,
       _title = title,
       _autofillHints = autofillHints,
       _keyboardType = keyboardType,
       _validator = validator,
       _note = note;

  final TextEditingController? _controller;
  final List<TextInputFormatter>? _inputFormatters;
  final String? Function(String?)? _validator;
  final Iterable<String>? _autofillHints;
  final TextInputType? _keyboardType;
  final String _title;
  final String? _note;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,

      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2),
          child: Text(_title, style: AppTextStyles.text.lgBold.copyWith(
            fontSize: 18
          )),
        ),
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(8),
          child: TextFormField(
            controller: _controller,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            inputFormatters: _inputFormatters,
            decoration: InputDecoration(border: InputBorder.none, filled: true),
            validator: _validator,
            autofillHints: _autofillHints,
            keyboardType: _keyboardType,
          ),
        ),
        if (_note != null)
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Text(
              _note,
              style: AppTextStyles.text.xsSemiBold.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 8,
              ),
            ),
          ),
      ],
    );
  }
}
