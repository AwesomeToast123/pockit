import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:pockit/common/themes.dart';

class CreateTitleCardWidget extends StatelessWidget {
  const CreateTitleCardWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(FontAwesomeIcons.x, color: pockitGreen),
        Gap(10),
        Text(title, style: TextStyle(color: pockitGreen, fontSize: 20)),
        Gap(200),
        Icon(FontAwesomeIcons.check, color: pockitGreen),
      ],
    );
  }
}
