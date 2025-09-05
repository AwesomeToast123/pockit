import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/create_form_widget.dart';
import 'package:pockit/features/home_screen/widgets/create_title_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/pockit_button_widget.dart';

class CreateGoalWidget extends StatefulWidget {
  const CreateGoalWidget({super.key});

  @override
  State<CreateGoalWidget> createState() => _CreateGoalWidgetState();
}

class _CreateGoalWidgetState extends State<CreateGoalWidget> {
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
            CreateTitleCardWidget(title: "New Goal"),
            Gap(50),
            CreateFormWidget(title: "Name", isNumber: false),
            Gap(15),
            CreateFormWidget(title: "Target Amount", isNumber: true),
            Gap(15),
            CreateFormWidget(title: "Target Saved", isNumber: true),
            Gap(15),
            CreateFormWidget(title: "Desired Date", isNumber: true),
            Gap(100),
            PockitButtonWidget(textButton: "CREATE BUDGET", callbackFunction: (){}),
          ],
        ),
      ),
    );
  }
}
