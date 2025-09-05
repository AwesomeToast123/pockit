import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';

class AccountCardInfoWidget extends StatelessWidget {
  const AccountCardInfoWidget({
    required this.name,
    required this.amount,
    super.key,
  });

  final String name;
  final double amount;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 3,
        itemBuilder: (BuildContext context, index) {
          return Padding(
            padding: EdgeInsets.all(10),
            child: Container(
              height: 10,
              width: 150,
              decoration: BoxDecoration(
                color: pockitGreen,
                border: Border.all(color: white),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Padding(
                padding: EdgeInsets.all(5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name ?? "Hello World", style: TextStyle(color: white)),
                    Text(
                      amount.toString() ?? "1000",
                      style: TextStyle(color: white),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
