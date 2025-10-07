import 'package:expense_tracker/domain/models/user/user.dart';
import 'package:expense_tracker/utils/result.dart';

/// Data source for user related data
abstract class UserRepository {
  /// Get current user
  Future<Result<User>> getUser(String userId);
}