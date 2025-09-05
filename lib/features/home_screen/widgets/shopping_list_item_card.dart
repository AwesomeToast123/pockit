import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:pockit/common/themes.dart';

class ShoppingListItemCard extends StatelessWidget {
  const ShoppingListItemCard({
    required this.item,
    required this.price,
    super.key,
  });

  final String item;
  final double price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(item, style: TextStyle(fontSize: 15)),
        Gap(150),
        Text(price.toString()),
        Gap(20),
        Icon(FontAwesomeIcons.solidTrashCan, color: pockitGreen, size: 25),
        Gap(20),
        Icon(FontAwesomeIcons.ellipsisVertical, color: pockitGreen, size: 30),
      ],
    );
  }
}
