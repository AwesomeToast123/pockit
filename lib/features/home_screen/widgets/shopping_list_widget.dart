import 'package:flutter/material.dart';
import 'package:pockit/common/themes.dart';
import 'package:pockit/features/home_screen/screens/grocery_list_edit_screen.dart';
import 'package:pockit/features/home_screen/widgets/shopping_list_item_card.dart';

class ShoppingListWidget extends StatelessWidget {
  const ShoppingListWidget({
    this.item = "Bread",
    this.price = 1000.2,
    super.key,
  });

  final String item;
  final double price;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 500,
      decoration: BoxDecoration(border: Border.all(color: Colors.black)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Shopping List",
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 2,
              itemBuilder:
                  (context, index) => Padding(
                    padding: EdgeInsets.all(10),
                    child: ShoppingListItemCard(item: item ?? "Bread", price: price ?? 1000),
                  ),
              ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => GroceryListEditWidget(
                          title: "Grocery List",
                          price: 900.0,
                          item: "Bread",
                        ),
                  ),
                );
              },
              child: Text(
                "VIEW MORE",
                style: TextStyle(
                  color: pockitGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
