import '../../core/common/repositories/base_api_repository.dart';
import '../../core/utils/resources/data_state.dart';
import '../../domain/model/request/google_signin_request_model.dart';
import '../../domain/model/response/google_signin_model.dart';
import '../../domain/repositories/google_signin_repository.dart';
import '../datasource/remote/google_signin_service.dart';

class GoogleSigninRepositoryImp extends BaseApiRepository
    implements GoogleSigninRepository {
  GoogleSigninRepositoryImp({required GoogleSigninService googleSigninService})
      : _googleSigninService = googleSigninService;

  final GoogleSigninService _googleSigninService;

  @override
  Future<DataState<GoogleSigninModel>> googleSignIn({
    required GoogleSigninRequestModel request,
  }) =>
      getStateOf<GoogleSigninModel>(
        request: () => _googleSigninService.googleSignIn(request),
      );
}
