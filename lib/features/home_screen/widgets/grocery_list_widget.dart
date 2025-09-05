import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/create_title_card_widget.dart';

class GroceryListWidget extends StatefulWidget {
  const GroceryListWidget({super.key});

  @override
  State<GroceryListWidget> createState() => _GroceryListWidgetState();
}

class _GroceryListWidgetState extends State<GroceryListWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Gap(20),
            CreateTitleCardWidget(title: "New Budget"),
            Gap(50),
          ],
        ),
      ),
    );
  }
}
