
import 'package:dio/dio.dart';

import '../model/Posts.dart';


class ApiService {
  final Dio dio;

  ApiService(this.dio);

  Future<List<Posts>> getPosts() async {

      final response = await dio.get("/posts");

      if (response.statusCode == 200) {
        return (response.data as List).map((e) => Posts.fromJson(e)).toList();
      } else {
        return [];
      }

  }
}
