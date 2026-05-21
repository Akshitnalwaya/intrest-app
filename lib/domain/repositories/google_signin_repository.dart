import '../../core/utils/resources/data_state.dart';
import '../model/request/google_signin_request_model.dart';
import '../model/response/google_signin_model.dart';

abstract class GoogleSigninRepository {
  Future<DataState<GoogleSigninModel>> googleSignIn({
    required GoogleSigninRequestModel request,
  });
}
