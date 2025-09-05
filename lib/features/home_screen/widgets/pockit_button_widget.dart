import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';

class PockitButtonWidget extends StatelessWidget {
  const PockitButtonWidget({
    required this.textButton,
    required this.callbackFunction,
    super.key,
  });

  final String textButton;
  final VoidCallback callbackFunction;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 70,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: pockitGreen,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
        ),
        onPressed: callbackFunction,
        child: Text(
          textButton,
          style: TextStyle(
            color: white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
