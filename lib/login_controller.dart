import 'package:demo_project/get_model.dart' show GetAllModel;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginController extends GetxController {
  RxList<GetAllModel> getAllList = <GetAllModel>[].obs;
  RxBool isLoading = false.obs;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  
  Future<void> getAllData() async {
    try {
      isLoading(true);

      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        getAllList.value = data.map((e) => GetAllModel.fromJson(e)).toList();
      } else {
        print('Server error${response.statusCode}');
      }
    } catch (e) {
      print('Exception${e.toString()}');
    } finally {
      isLoading(false);
    }
  }
String? validateEmail(String value) {
    if (value.isEmpty) {
      return 'Email is required';
    } else {
      return null;
    }
  }

  String? validatePassword(String value) {
    if (value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Minimum 6 characters';
    }
    return null;
  }

  void clear() {
    passwordController.clear();
    emailController.clear();
  }

  @override
  void onInit() {
    getAllData();
    super.onInit();
  }
}
