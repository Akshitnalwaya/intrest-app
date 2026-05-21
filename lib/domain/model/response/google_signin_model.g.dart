// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_signin_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleSigninModel _$GoogleSigninModelFromJson(Map<String, dynamic> json) =>
    GoogleSigninModel(
      user: UserResponseModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
    );

Map<String, dynamic> _$GoogleSigninModelToJson(GoogleSigninModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'token': instance.token,
    };
