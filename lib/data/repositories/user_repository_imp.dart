import '../../core/common/repositories/base_api_repository.dart';
import '../../core/utils/resources/data_state.dart';
import '../../domain/model/response/user_response_model.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasource/remote/user_service.dart';

class UserRepositoryImp extends BaseApiRepository implements UserRepository {
  UserRepositoryImp({required UserService userService})
      : _userService = userService;

  final UserService _userService;

  @override
  Future<DataState<UserResponseModel>> getMe() =>
      getStateOf<UserResponseModel>(request: () => _userService.getMe());

  @override
  Future<DataState<void>> deleteAccount() =>
      getStateOf<void>(request: () => _userService.deleteAccount());
}
