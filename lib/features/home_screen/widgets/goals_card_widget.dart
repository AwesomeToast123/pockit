import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/widgets/bar_guage_widget.dart';
import 'package:pockit/features/home_screen/screens/create_goal_screen.dart';

class GoalsCardWidget extends StatelessWidget {
  const GoalsCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 500,
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text("Goals", style: TextStyle(fontSize: 20)),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Text("How much I can spend to meet my budget"),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: BarGaugeWidgetCustom(amount: 11.0, percent: 11.0),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CreateGoalWidget()),
                );
              },
              child: Text(
                "CREATE GOAL PLAN",
                style: TextStyle(color: pockitGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
