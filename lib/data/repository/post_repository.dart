import 'dart:developer';

import '../api/api_service.dart';
import '../model/Users.dart';

class UserRepository {
  final ApiService apiService;

  UserRepository(this.apiService);

  Future<List<Users>> fetchUsers() async {
    try {
      List<Users> user = await apiService.getPosts();
      return user;
    } catch (e) {
      log(e.toString());
      return [];
    }
  }
}
