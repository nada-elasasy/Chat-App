import 'package:flutter/material.dart';

class CustomFormField extends StatefulWidget {
  const CustomFormField({
    super.key,
    required this.hintText,
    required this.validator,
    this.onChanged,
    this.isPassword = false,
    this.keyboardType = TextInputType.emailAddress,
  });

  final TextInputType keyboardType;

  final String hintText;
  final FormFieldValidator<String> validator;
  final ValueChanged<String>? onChanged;
  final bool isPassword;

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  late bool _hidden = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white),
    );
    return TextFormField(
      obscureText: _hidden,
      keyboardType: widget.isPassword ? null : widget.keyboardType,
      autocorrect: false,
      validator: widget.validator,
      onChanged: widget.onChanged,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.white),
        enabledBorder: border,
        border: border,
        suffixIcon: widget.isPassword
            ? IconButton(
                tooltip: _hidden ? 'Show password' : 'Hide password',
                color: Colors.white,
                onPressed: () => setState(() => _hidden = !_hidden),
                icon: Icon(
                    _hidden ? Icons.visibility : Icons.visibility_off),
              )
            : null,
      ),
    );
  }
}
