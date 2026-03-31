import 'package:flutter/material.dart';

class Message {
  static void showMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(title)));
  }
}
