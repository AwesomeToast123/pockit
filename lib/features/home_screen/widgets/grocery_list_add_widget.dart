import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/grocery_list_form.dart';
import 'package:pockit/features/home_screen/widgets/pockit_button_widget.dart';

class GroceryListAddWidget extends StatefulWidget {
  const GroceryListAddWidget({super.key});

  @override
  State<GroceryListAddWidget> createState() => _GroceryListAddWidgetState();
}

class _GroceryListAddWidgetState extends State<GroceryListAddWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: GroceryListForm(
            title: "Target Amount",
            isNumber: false,
            hintText: "Item Name",
          ),
        ),
        Gap(20),
        SizedBox(
          width: 120,
          child: GroceryListForm(
            title: "Currency",
            isNumber: true,
            hintText: "Price",
          ),
        ),
        Gap(20),
        PockitButtonWidget(
          textButton: "Add",
          callbackFunction: () {},
          heightButton: 40,
          widthButton: 90,
        ),
      ],
    );
  }
}
