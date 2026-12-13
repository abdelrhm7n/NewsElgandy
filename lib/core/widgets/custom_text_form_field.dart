import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.maxLines=1,
    this.validator,
    this.suffix,
    this.obscureText = false,
    required this.title,
  });
  final TextEditingController controller;
  final String hintText;
  final String title;
  final int? maxLines;
  final Widget? suffix;
  final bool obscureText;
  final Function(String?)? validator;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isPassword = false;

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: theme.textTheme.displaySmall!.copyWith(fontSize: 16),
        ),
        SizedBox(height: 10),
        TextFormField(
          validator: widget.validator != null
              ? (String? value) => widget.validator!(value)
              : null,
          controller: widget.controller,
          cursorColor: Colors.white,
          style: theme.textTheme.labelMedium,
          maxLines: widget.maxLines,
          obscureText: widget.obscureText && !isPassword,
          decoration: InputDecoration(
            hintText: widget.hintText,
            suffixIcon: widget.obscureText
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                    icon: isPassword
                        ? Icon(Icons.visibility)
                        : Icon(Icons.visibility_off),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
