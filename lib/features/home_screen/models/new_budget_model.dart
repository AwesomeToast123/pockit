

import 'package:freezed_annotation/freezed_annotation.dart';
part 'new_budget_model.freezed.dart';
part 'new_budget_model.g.dart';


@freezed
abstract class NewBudgetModel with _$NewBudgetModel{
  factory NewBudgetModel({
    @JsonKey(name: "budget_id") required int budgetId,
    @JsonKey(name: "budget_name") required String budgetName,
    @JsonKey(name: "currency") required String currency,
    @JsonKey(name: "budget_amnt") required double budgetAmnt,
  }) = _NewBudgetModel;

  factory NewBudgetModel.fromJson(Map<String, dynamic> json) => _$NewBudgetModelFromJson(json);

}