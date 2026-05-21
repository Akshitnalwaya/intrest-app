import 'package:json_annotation/json_annotation.dart';

part 'user_response_model.g.dart';

@JsonSerializable()
class UserResponseModel {
  const UserResponseModel({
    required this.id,
    required this.email,
    this.name,
    this.photoUrl,
    this.onboardingCompleted,
    this.createdAt,
  });

  factory UserResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserResponseModelFromJson(json);

  final String id;
  final String email;
  final String? name;

  @JsonKey(name: 'photo_url')
  final String? photoUrl;

  @JsonKey(name: 'onboarding_completed')
  final bool? onboardingCompleted;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$UserResponseModelToJson(this);
}
