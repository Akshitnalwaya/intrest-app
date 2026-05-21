import 'package:json_annotation/json_annotation.dart';

import 'user_response_model.dart';

part 'google_signin_model.g.dart';

@JsonSerializable()
class GoogleSigninModel {
  const GoogleSigninModel({required this.user, required this.token});

  factory GoogleSigninModel.fromJson(Map<String, dynamic> json) =>
      _$GoogleSigninModelFromJson(json);

  final UserResponseModel user;
  final String token;

  Map<String, dynamic> toJson() => _$GoogleSigninModelToJson(this);
}
