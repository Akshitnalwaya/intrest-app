import 'package:json_annotation/json_annotation.dart';

part 'google_signin_request_model.g.dart';

@JsonSerializable()
class GoogleSigninRequestModel {
  const GoogleSigninRequestModel({required this.idToken});

  factory GoogleSigninRequestModel.fromJson(Map<String, dynamic> json) =>
      _$GoogleSigninRequestModelFromJson(json);

  @JsonKey(name: 'id_token')
  final String idToken;

  Map<String, dynamic> toJson() => _$GoogleSigninRequestModelToJson(this);
}
