
import 'package:freezed_annotation/freezed_annotation.dart';
part 'account_model.g.dart';
part 'account_model.freezed.dart';

@freezed
abstract class AccountModel with _$AccountModel{

  factory AccountModel({
     @JsonKey(name: "id") required int id,
     @JsonKey(name: "account_type") required String accountType,
     @JsonKey(name: "balance") required double balance,
     @JsonKey(name: "name") required String name,
  }) = _AccountModel;

  factory AccountModel.fromJson(Map<String, dynamic> json) => _$AccountModelFromJson(json);

}