import 'package:freezed_annotation/freezed_annotation.dart';
part 'shopping_list_model.g.dart';
part 'shopping_list_model.freezed.dart';

@freezed
abstract class ShoppingListModel with _$ShoppingListModel {
    factory ShoppingListModel({
      @JsonKey(name: "shopping_id") required int shoppingId,
      @JsonKey(name: "price") required double price,
      @JsonKey(name: "item_name") required String itemName,
      @JsonKey(name: "account_id") required int accountId,
   }) = _ShoppingListModel;

   factory ShoppingListModel.fromJson(Map<String, dynamic> json) => _$ShoppingListModelFromJson(json);
}