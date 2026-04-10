import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:todo/data/apiService/dio_handler.dart';

import '../model/Users.dart';

class ApiService {
  static final Dio dioHandler = DioHandler().dio;

  static Future<List<Users>> getPosts() async {
    try {
      final response = await dioHandler.get("/posts");

      if (response.statusCode == 200) {
        return (response.data as List).map((e) => Users.fromJson(e)).toList();
      } else {
        return [];
      }
    } on SocketException catch (e)   {
      log("Unexpected Error: $e");

      return [];
    }
  }
}
