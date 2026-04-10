import 'package:dio/dio.dart';
import 'package:mobx/mobx.dart';
import 'package:todo/data/api/api_service.dart';
import 'package:todo/data/api/dio_client.dart';
import 'package:todo/data/model/Users.dart';
import 'package:todo/data/repository/user_repository.dart';

part 'user_details_store.g.dart';

class UserDetailsStore = _UserDetailsStore with _$UserDetailsStore;

final userDetailsStore = UserDetailsStore();
final Dio dio = DioClient().dio;
final ApiService apiService = ApiService(dio);
final UserRepository repository = UserRepository(apiService);

abstract class _UserDetailsStore with Store {
  @observable
  bool isLoading = true;

  @observable
  ObservableList<Users> userResponse = ObservableList();

  @action
  Future<void> fetchUsers() async {
    try {
      isLoading = true;
      userResponse = ObservableList.of(await repository.fetchUsers());
    } finally {
      isLoading = false;
      //
      // Future.delayed(
      //   Duration(seconds: 10),
      // ).whenComplete(() => isLoading = false);
    }
  }
}
