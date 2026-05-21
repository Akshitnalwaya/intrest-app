import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/constants/api/api_constants.dart';
import '../../../domain/model/response/user_response_model.dart';

part 'user_service.g.dart';

@RestApi()
abstract class UserService {
  factory UserService(Dio dio, {String baseUrl}) = _UserService;

  @GET(ApiConstants.getMe)
  Future<HttpResponse<UserResponseModel>> getMe();

  @DELETE(ApiConstants.deleteAccount)
  Future<HttpResponse<void>> deleteAccount();
}
