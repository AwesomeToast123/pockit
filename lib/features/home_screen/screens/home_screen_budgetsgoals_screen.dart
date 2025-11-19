import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/budget_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/goals_card_widget.dart';

class HomeScreenBudgetsgoalsScreen extends StatelessWidget {
  const HomeScreenBudgetsgoalsScreen({super.key});

  @override
  Widget build(BuildContext context)
  {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GoalsCardWidget(),
              Gap(50),
              BudgetCardWidget(),
              Gap(50),
            ],
          ),
        ),
      ),
    );
  }
}
