import '../../core/utils/resources/data_state.dart';
import '../model/response/user_response_model.dart';

abstract class UserRepository {
  Future<DataState<UserResponseModel>> getMe();
  Future<DataState<void>> deleteAccount();
}
