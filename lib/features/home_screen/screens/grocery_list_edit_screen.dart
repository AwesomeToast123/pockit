import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/widgets/create_title_card_widget.dart';
import 'package:pockit/features/home_screen/widgets/grocery_list_add_widget.dart';

class GroceryListEditWidget extends StatefulWidget {
  const GroceryListEditWidget({
    required this.title,
    required this.price,
    required this.item,
    super.key,
  });

  final String title;
  final double price;
  final String item;

  @override
  State<GroceryListEditWidget> createState() => _GroceryListEditWidgetState();
}

class _GroceryListEditWidgetState extends State<GroceryListEditWidget> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Gap(30),
              CreateTitleCardWidget(title: widget.title),
              Gap(40),
              SizedBox(
                width: 1000,
                height: 400,
                child: ListView.builder(
                  itemCount: 2,
                  itemBuilder:
                      (context, index) => ListTileTheme(
                        horizontalTitleGap: 10,
                        child: SingleChildScrollView(
                          child:   CheckboxListTile(
                            side: BorderSide(color: pockitGreen, width: 2),
                            checkColor: white,
                            activeColor: pockitGreen,
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(
                              widget.item,
                              style: TextStyle(color: pockitGreen),
                            ),
                            value: false,
                            onChanged: (bool? value) {},
                            secondary: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  widget.price.toString(),
                                  style: TextStyle(
                                    color: pockitGreen,
                                    fontSize: 20,
                                  ),
                                ),
                                Gap(20),
                                Icon(FontAwesomeIcons.bars, color: pockitGreen),
                                Gap(10),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                       //items.removeAt(index);
                                    });
                                  },
                                  child: Icon(
                                    FontAwesomeIcons.solidTrashCan,
                                    color: pockitGreen,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                ),
              ),
              Gap(40),
              GroceryListAddWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
