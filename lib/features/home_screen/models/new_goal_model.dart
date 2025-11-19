import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_goal_model.freezed.dart';
part 'new_goal_model.g.dart';


@freezed
abstract class NewGoalModel with _$NewGoalModel {
   factory NewGoalModel({
     @JsonKey(name: "new_goal_id") required int newGoalId,
     @JsonKey(name: "target_decimal") required double targetDecimal,
     @JsonKey(name: "goal_name") required String goalName,
     @JsonKey(name: "currency") required String currency,
     @JsonKey(name: "target_saved") required double targetSaved,

  }) = _NewGoalModel;

   factory NewGoalModel.fromJson(Map<String, dynamic> json) => _$NewGoalModelFromJson(json);
}