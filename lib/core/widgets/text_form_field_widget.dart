import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final bool multilines;
  final String name;

  const TextFormFieldWidget({
    super.key,
    required this.controller,
    required this.multilines,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      child: TextFormField(
        minLines: multilines ? 6 : 1,
        maxLines: multilines ? 6 : 1,
        controller: controller,
        validator: (val) => val!.isEmpty ? "$name Can't be empty" : null,
        decoration: InputDecoration(hintText: name),
      ), // TextFormField
    ); // Padding
  }
}
