import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/constants/api/api_constants.dart';
import '../../../domain/model/request/google_signin_request_model.dart';
import '../../../domain/model/response/google_signin_model.dart';

part 'google_signin_service.g.dart';

@RestApi()
abstract class GoogleSigninService {
  factory GoogleSigninService(Dio dio, {String baseUrl}) = _GoogleSigninService;

  @POST(ApiConstants.googleSignIn)
  Future<HttpResponse<GoogleSigninModel>> googleSignIn(
    @Body() GoogleSigninRequestModel request,
  );
}
