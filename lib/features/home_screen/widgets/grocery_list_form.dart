import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';

class GroceryListForm extends StatefulWidget {
  const GroceryListForm({
    required this.isNumber,
    required this.hintText,
    required this.title,
    super.key,
  });

  final String title;
  final bool isNumber;
  final String hintText;

  @override
  State<GroceryListForm> createState() => _GroceryListFormState();
}

class _GroceryListFormState extends State<GroceryListForm> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: widget.isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: grey),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: black),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: black),
        ),
      ),
    );
  }
}
