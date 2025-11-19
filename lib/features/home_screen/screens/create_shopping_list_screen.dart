import 'package:flutter/material.dart';
import 'package:pockit/features/home_screen/widgets/create_title_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/grocery_list_form.dart';
import 'package:pockit/features/home_screen/widgets/pockit_button_widget.dart';

class CreateShoppingListScreen extends StatelessWidget {
  const CreateShoppingListScreen({super.key, required this.title});

  final String title;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              CreateTitleCardWidget(title: title),
              Text("Create List"),
              Text("Whatever you want put it on the list :)"),
              GroceryListForm(
                title: "Item",
                isNumber: false,
                hintText: "Input item on your list",
              ),
              PockitButtonWidget(textButton: "Add", callbackFunction: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
