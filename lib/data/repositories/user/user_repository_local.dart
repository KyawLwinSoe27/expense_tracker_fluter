import 'package:expense_tracker/data/repositories/user/user_repository.dart';
import 'package:expense_tracker/data/services/local/dao/user_dao.dart';
import 'package:expense_tracker/domain/models/user/user.dart';
import 'package:expense_tracker/utils/result.dart';


class UserRepositoryLocal implements UserRepository {
  final UserDataDao _userDataDao;

  UserRepositoryLocal(this._userDataDao);

  @override
  Future<Result<User>> getUser(String id) async {
    try {
      final userMaps = await _userDataDao.getAllExpenses();
      if (userMaps.isNotEmpty) {
        final user = User.fromJson(userMaps.first);
        return Result.ok(user);
      } else {
        return Result.error(Exception('No user found'));
      }
    } on Exception catch (e) {
      return Result.error(e);
    }
  }
}