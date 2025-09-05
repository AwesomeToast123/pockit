import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';

class CreateFormWidget extends StatefulWidget {
  const CreateFormWidget({
    required this.title,
    required this.isNumber,
    super.key,
  });

  final String title;
  final bool isNumber;

  @override
  State<CreateFormWidget> createState() => _CreateFormWidgetState();
}

class _CreateFormWidgetState extends State<CreateFormWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: TextStyle(color: pockitGreen)),
          TextField(
            keyboardType:
            widget.isNumber ? TextInputType.number : TextInputType.text,
            decoration: InputDecoration(
               focusedBorder: const UnderlineInputBorder(
                  borderSide: BorderSide(color: pockitGreen),

               ),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: pockitGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
