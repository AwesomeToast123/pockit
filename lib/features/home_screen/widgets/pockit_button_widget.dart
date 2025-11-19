import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';

class PockitButtonWidget extends StatelessWidget {
  const PockitButtonWidget({
    required this.textButton,
    required this.callbackFunction,
    this.widthButton = 300,
    this.heightButton = 70,
    super.key,
  });

  final String textButton;
  final VoidCallback callbackFunction;
  final double? widthButton;
  final double? heightButton;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widthButton,
      height: heightButton,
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
