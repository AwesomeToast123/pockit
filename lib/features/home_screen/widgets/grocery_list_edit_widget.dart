import 'package:flutter/material.dart';

class GroceryListEditWidget extends StatefulWidget {
  const GroceryListEditWidget({super.key});


  @override
  State<GroceryListEditWidget> createState() => _GroceryListEditWidgetState();
}

class _GroceryListEditWidgetState extends State<GroceryListEditWidget> {
  @override
  Widget build(BuildContext context) {
    return ListTileTheme(
        horizontalTitleGap: 10,
        child: CheckboxListTile(
          title: Text(""),
          value: null,
          onChanged: (bool? value) {  },
        ),
    );
  }
}
