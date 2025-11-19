import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:pockit/features/home_screen/widgets/accounts_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/budget_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/goals_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/pie_chart_widget.dart';
import 'package:pockit/features/home_screen/widgets/shopping_list_widget.dart';

class HomeScreenAccountsScreen extends StatelessWidget {
  const HomeScreenAccountsScreen({
    required this.dayExpended,
    required this.price,
    super.key,
  });

  final int dayExpended;
  final double price;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AccountsCardWidget(),
              Gap(50),
              PieChartWidget(daysExpended: dayExpended, price: price),
              Gap(50),
              ShoppingListWidget(),
              Gap(50),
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
