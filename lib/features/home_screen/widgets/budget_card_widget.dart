import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/widgets/create_budget_widget.dart';

import 'bar_guage_widget.dart';

class BudgetCardWidget extends StatelessWidget {
  const BudgetCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        height: 200,
        width: 500,
        decoration: BoxDecoration(border: Border.all(color: Colors.black)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(10),
              child: Text("Budget", style: TextStyle(fontSize: 20)),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: Text("How much have I saved?"),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: BarGaugeWidgetCustom(amount: 11.0, percent: 11.0),
            ),
            Padding(
              padding: EdgeInsets.all(10),
              child: InkWell(
                onTap: () {
                  Navigator.push(context,  MaterialPageRoute(builder: (context) => CreateBudgetWidget()),
                  );
                },
                child: Text(
                  "CREATE YOUR BUDGET",
                  style: TextStyle(color: pockitGreen),
                ),
              ),
            ),
          ],
        ),
      );
  }
}
