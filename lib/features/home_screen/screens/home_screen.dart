import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/screens/home_screen_accounts_screen.dart';
import 'package:pockit/features/home_screen/screens/home_screen_budgetsgoals_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: 0,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: white,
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
          title: const Text('Home', style: TextStyle(color: white)),
        ),
        body: const TabBarView(
            children: [
                HomeScreenAccountsScreen(price: 5000, dayExpended: 30),
                HomeScreenBudgetsgoalsScreen(),
            ],
        ),
      ),
    );
  }
}
