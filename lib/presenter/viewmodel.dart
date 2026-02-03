import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../base/base_state.dart';
import '../base/base_state_provider.dart';
import '../base/base_viewmodel.dart';
import '../models/error_data.dart';
import '../models/user_data.dart';
import '../services/repo.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl();
});

class UserViewModel extends BaseViewModel<List<UserData>> {
  final UserRepository repo;

  UserViewModel(this.repo) : super(BaseViewState<List<UserData>>());

  Future<void> fetchAllUsers() async {
    if (state.isLoading == true) return;

    try {
      isLoading = true;
      state = state.copyWith(error: null);
      final userDataList = await repo.getAllUsers();
      if (userDataList.isNotEmpty) {
        data = userDataList; 
      } else {
        error = ErrorResponse(
          error: 'No data found',
          description: 'No data found',
        );
      }
      isLoading = false;
    } catch (e) {
      isLoading = false;
      error = ErrorResponse(
        error: e.toString(),
        description: 'Failed to fetch user data',
      );
    }
  }
}

final userViewModelProvider =
    BaseStateProvider<List<UserData>, UserViewModel>(
  (ref) {
    final repository = ref.watch(userRepositoryProvider);
    return UserViewModel(repository);
  },
);
