// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'google_signin_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GoogleSigninRequestModel _$GoogleSigninRequestModelFromJson(
        Map<String, dynamic> json) =>
    GoogleSigninRequestModel(
      idToken: json['id_token'] as String,
    );

Map<String, dynamic> _$GoogleSigninRequestModelToJson(
        GoogleSigninRequestModel instance) =>
    <String, dynamic>{
      'id_token': instance.idToken,
    };
