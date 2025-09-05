import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/create_form_widget.dart';
import 'package:pockit/features/home_screen/widgets/create_title_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/pockit_button_widget.dart';

class CreateBudgetWidget extends StatefulWidget {
  const CreateBudgetWidget({super.key});

  @override
  State<CreateBudgetWidget> createState() => _CreateBudgetWidgetState();
}

class _CreateBudgetWidgetState extends State<CreateBudgetWidget> {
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
            CreateFormWidget(title: "Name", isNumber: false),
            Gap(15),
            CreateFormWidget(title: "Period", isNumber: true),
            Gap(15),
            Row(
              children: [
                SizedBox(
                  width: 150,
                  child: CreateFormWidget(title: "Target Amount", isNumber: true),
                ),
                Gap(30),
                SizedBox(
                  width: 150,
                  child: CreateFormWidget(title: "Currency", isNumber: false),
                ),
              ],
            ),
            Gap(15),
            CreateFormWidget(title: "Account", isNumber: true),
            Gap(100),
            PockitButtonWidget(textButton: "CREATE BUDGET", callbackFunction: (){}),
          ],
        ),
      ),
    );
  }
}
