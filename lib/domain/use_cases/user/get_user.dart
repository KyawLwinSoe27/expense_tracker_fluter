import 'package:expense_tracker/data/repositories/user/user_repository.dart';
import 'package:expense_tracker/domain/models/user/user.dart';
import 'package:expense_tracker/utils/result.dart';

class GetUserUseCase {
  final UserRepository _userRepository;
  GetUserUseCase(this._userRepository);

  Future<Result<User>> call(String userId) {
    return _userRepository.getUser(userId);
  }
}