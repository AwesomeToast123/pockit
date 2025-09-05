import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/widgets/accounts_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/budget_card_widget.dart'
    show BudgetCardWidget;
import 'package:pockit/features/home_screen/widgets/goals_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/pie_chart_widget.dart';
import 'package:pockit/features/home_screen/widgets/shopping_list_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () => {},
          child: Icon(FontAwesomeIcons.circlePlus, color: pockitGreen),
        ),
        appBar: AppBar(
          backgroundColor: pockitGreen,
          bottom: const TabBar(
            indicatorColor: white,
            unselectedLabelColor: white,
            labelColor: white,
            tabs: [
              Tab(child: Text("Accounts", style: TextStyle(fontSize: 20))),
              Tab(
                child: Text(
                  "Budgets and Goals",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
          title: const Text('Tabs Demo', style: TextStyle(color: white)),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AccountsCardWidget(),
                  Gap(50),
                  PieChartWidget(daysExpended: 30, price: 5000.0),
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
        ),
      ),
    );
  }
}
