import 'package:expense_tracker/domain/models/user/user.dart';
import 'package:expense_tracker/domain/use_cases/user/get_user.dart';
import 'package:expense_tracker/utils/result.dart';
import 'package:flutter/foundation.dart';

enum ViewState { idle, loading, success, error }


class UserViewModel extends ChangeNotifier {
  final GetUserUseCase _getUserUseCase;

  UserViewModel(this._getUserUseCase);

  User? user;
  String? error;
  ViewState state = ViewState.idle;

  Future<void> loadUser(String userId) async {
    state = ViewState.loading;
    notifyListeners();

    Result result = await _getUserUseCase(userId);
    if (result is Ok<User>) {
      user = result.value;
      error = null;
      state = ViewState.success;
    } else if (result is Error<User>) {
      error = result.error.toString();
      user = null;
      state = ViewState.error;
    }
    notifyListeners();
  }
}
