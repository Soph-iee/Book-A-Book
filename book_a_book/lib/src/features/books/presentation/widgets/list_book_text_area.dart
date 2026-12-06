import 'package:flutter/material.dart';

class ListBookTextArea extends StatelessWidget {
  const ListBookTextArea({
    super.key,
    required this.controller,
    required this.hint,
    required this.decoration,
  });

  final TextEditingController controller;
  final String hint;
  final InputDecoration decoration;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      minLines: 3,
      maxLines: 5,
      textCapitalization: TextCapitalization.sentences,
      decoration: decoration.copyWith(hintText: hint),
    );
  }
}
