import 'package:expense_tracker/data/repositories/user/user_repository.dart';
import 'package:expense_tracker/data/services/remote/api_client.dart';
import 'package:expense_tracker/domain/models/user/user.dart';
import 'package:expense_tracker/utils/result.dart';


class UserRepositoryRemote implements UserRepository {
  final ApiClient _apiClient;

  const UserRepositoryRemote(this._apiClient);

  @override
  Future<Result<User>> getUser(String userId) async {
    Map<String, dynamic>? queryParameters = {"userId": userId};
    try {
      final response = await _apiClient.get("/posts", queryParameters: queryParameters);
      if (response.statusCode == 200) {
        final user = User.fromJson(response.data);
        return Result.ok(user);
      } else {
        return Result.error(Exception('Failed to load user: ${response.statusCode}'));
      }
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}